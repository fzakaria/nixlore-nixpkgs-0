From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] protozero: 1.8.1 -> 1.8.2
Date: Thu, 23 Jul 2026 11:10:03 +0000
Message-ID: <544688.c5057707829@nixpkgs.nixlore.dev>
In-Reply-To: <544688@nixpkgs.nixlore.dev>
References: <544688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544688#issuecomment-5057707829
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `x86_64-linux`
> ❌ 1 package failed to build:
>
>     * apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)

I can't reproduce that build failure locally.
```bash
git fetch origin 87c311cb01b884140289f7fd562646697b6dec26
git checkout FETCH_HEAD
nix build --no-link .#apacheHttpdPackages.mod_tile
```
succeeds for me.

output of `nix run nixpkgs#nix-info -- -m`
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.177, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(das-g): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1xpkbpbyyx54zb0m66dc9721p51fyhji-source`
