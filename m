From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmd: init at 0-unstable-2026-01-28
Date: Thu, 12 Mar 2026 14:38:34 +0000
Message-ID: <484930.c4047279748@nixpkgs.nixlore.dev>
In-Reply-To: <484930@nixpkgs.nixlore.dev>
References: <484930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484930#issuecomment-4047279748
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And statix complained with:

```
$ statix check package.nix
[W04] Warning: Assignment instead of inherit from
    ╭─[package.nix:15:5]
    │
 15 │     rev = pin.rev;
    ·     ───────┬──────  
    ·            ╰──────── This assignment is better written with inherit
────╯
[W04] Warning: Assignment instead of inherit from
    ╭─[package.nix:21:5]
    │
 21 │     version = pin.version;
    ·     ───────────┬──────────  
    ·                ╰──────────── This assignment is better written with inherit
────╯
[W04] Warning: Assignment instead of inherit from
    ╭─[package.nix:45:3]
    │
 45 │   version = pin.version;
    ·   ───────────┬──────────  
    ·              ╰──────────── This assignment is better written with inherit
────╯
```
