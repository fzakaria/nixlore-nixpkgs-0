From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-cmake-modules: mark as dropped
Date: Thu, 14 May 2026 14:03:35 +0000
Message-ID: <520098.c4451375052@nixpkgs.nixlore.dev>
In-Reply-To: <520098@nixpkgs.nixlore.dev>
References: <520098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520098#issuecomment-4451375052
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build -vLf . extra-cmake-modules
error:
       … while evaluating a branch condition
         at /home/scrumplex/Projects/nixpkgs/pkgs/top-level/aliases.nix:27:5:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |     ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … while calling the 'throw' builtin
         at /home/scrumplex/Projects/nixpkgs/pkgs/top-level/aliases.nix:202:5:
          201|     name:
          202|     throw (
             |     ^
          203|       ''

       error: The libsForQt5.extra-cmake-modules package and the corresponding top-level extra-cmake-modules alias have been removed, as KDE Gear 5 and Plasma 5 have reached end of life.
       Please explicitly use kdePackages.extra-cmake-modules for the latest Qt 6-based version.
```
