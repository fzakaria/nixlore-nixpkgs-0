From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Wed, 26 Nov 2025 22:42:08 +0000
Message-ID: <437992.c3583452554@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3583452554
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged the latest master stremio-linux-shell (the rewrite), this one seems to work perfectly. 4k streams are playing in full 4k, hardware decoding is also working on both my Nvidia and AMD system

```
inputs.nixohess.packages.${pkgs.stdenv.hostPlatform.system}.stremio-linux-shell
```
https://gitlab.com/fazzi/nixohess/-/blob/main/parts/pkgs/packages/stremio-linux-shell.nix

further info on how to use if you're struggling: https://gitlab.com/fazzi/nixohess#packages
