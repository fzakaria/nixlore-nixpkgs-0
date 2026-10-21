From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: add `updateScript`
Date: Wed, 21 Oct 2026 08:39:29 +0000
Message-ID: <574594.c6311766144@nixpkgs.nixlore.dev>
In-Reply-To: <574594@nixpkgs.nixlore.dev>
References: <574594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574594#issuecomment-6311766144
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hey @Hythera when I raised this PR your PR was still targeting the beta release and in draft. I am a contributer to SQLPage and the person who broke the build by upgrading SQLPage to TypeScript. In interest of biasing for action I published this PR.

A comment on the original one would've been nicer since this PR started targeting the same unstable version as the original one.

> That said, I would prefer this PR be merged over yours as [this also adds SQLPage to the nixpkg upgrade script and thus future upgrades can be done via a script](https://github.com/NixOS/nixpkgs/pull/574594/changes/5d647bda89d97dca946978eed85af4f018bf8161). (possibly even as part of [SQLPage's release action](https://github.com/sqlpage/SQLPage/blob/main/.github/workflows/release.yml))

If your goal is to have automatic updates with for example `r-ryantm` adding the `nix-update-script` is unnecessary. Tools like `nix-update` or `nixpkgs-update` can already update the package just fine.
