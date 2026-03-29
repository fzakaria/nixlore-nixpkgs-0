From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 22:10:49 +0000
Message-ID: <504078.rc3006842704@nixpkgs.nixlore.dev>
In-Reply-To: <504078.patch.f9938b2b1a1a@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev> <504078.patch.f9938b2b1a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#discussion_r3006842704
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix

> @PerchunPak no error logs?

Weird, all of those plugins built okay or had a dependency failure (neotest) when I tried again. The only failure is `vimPlugins.conjure` and `sg-nvim` (Marc already sent the logs)

```
Fail    ||      conjure-source-directory returns the current working directory
            Expected objects to be equal.
            Passed in:
            (string) '/nix/store/swwkfc832s9spy8bs091y4ak653pky4y-vimplugin-conjure-4.59.0-unstable-2026-03-23'
            Expected:
            (string) '/build/source/.test/nvim/pack/main/start/conjure'

            stack traceback:
                ...-4.59.0-unstable-2026-03-23/lua/conjure-spec/fs_spec.lua:160: in main chunk
```
