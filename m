From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fusepy removal
Date: Wed, 20 May 2026 19:13:41 +0000
Message-ID: <522340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522340
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPackages.fusepy` depends on fuse2, which is being dropped in #521536. It is unmaintained, but has a few consumers in nixpkgs. 

cc @nbren12 @fabaff @devplayer0 @DavHau @mt-caret @aciceri @shelvacu @robbinch @timschumi 

One of the packages you maintain depends on `fusepy`. Could you check for me whether it can be updated to depend on something else (maybe `mfusepy`), or whether you're okay with dropping it? 

 $`rg fusepy -l `
```
pkgs/by-name/mt/mtkclient/package.nix
pkgs/by-name/gi/gitfs/package.nix
pkgs/development/python-modules/acme-tiny/default.nix
pkgs/by-name/co/copyparty/package.nix
pkgs/by-name/mp/mpy-utils/package.nix
pkgs/development/python-modules/gcsfs/default.nix
pkgs/development/python-modules/qemu/default.nix
pkgs/development/python-modules/fsspec/default.nix
pkgs/by-name/dp/dpt-rp1-py/package.nix
pkgs/development/python-modules/htmllistparse/default.nix
pkgs/development/python-modules/dissect-target/default.nix
```
Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522340
