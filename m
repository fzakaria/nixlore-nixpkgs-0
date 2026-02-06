From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Fri, 06 Feb 2026 18:35:11 +0000
Message-ID: <487046.rc2775493558@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2775493558
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/package.nix b/pkgs/by-name/pn/pnpmBuildHook/package.nix

This is also not next to the existing `pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh`

I know that they are quite different and this doesn't really fit in `fetch-pnpm-deps`, but I think they should stay together somehow.
For reference, in npm it's at `pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh`, but we don't have a `buildPnpmPackage` yet.
Not sure how to proceed.
