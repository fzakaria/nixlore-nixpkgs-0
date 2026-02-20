From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Fri, 20 Feb 2026 23:25:46 +0000
Message-ID: <491086.c3937623087@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3937623087
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update script is poorly written; for version and source code updates, you can use nix-update

Could I ask you to detail specifically what's poorly written @qzylinra?

I am assuming (on behalf of @KristijanZic - as I would think applies to any PR author with less than ~5-10 PRs under their belt) that:
- if they could think of something they should've changed to the better
- they would've done so

AFAICT;
- they're already using [`nixpkgs-update`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates),
- unless you meant [`nix-update`](https://github.com/Mic92/nix-update/#features),
    - which on it's own README doesn't list `buildDartPackage` as supported...?
