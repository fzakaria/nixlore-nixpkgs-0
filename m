From: "yueneiqi" <yueneiqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 12:04:14 +0000
Message-ID: <433364.rc2273202057@nixpkgs.nixlore.dev>
In-Reply-To: <433364.rc2273126154@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev> <433364.rc2273126154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273202057
X-GitHub-Login: yueneiqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix

As a workaround for the error below:
```
Bash(nix-build collectl.nix)
  ⎿  Error: error: cannot evaluate a function that has an argument without a value ('fetchurl')
            Nix attempted to evaluate a function as a top level expression; in
            this case it must have its arguments supplied either by default
            values, or passed explicitly with '--arg' or '--argstr'. See
            https://nixos.org/manual/nix/stable/language/constructs.html#functions.
            at /workspace/collectl.nix:3:3:
                 2| , stdenv
                 3| , fetchurl
                  |   ^
                 4| , perl
```
