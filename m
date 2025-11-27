From: "alexphanna" <alexphanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Thu, 27 Nov 2025 07:14:05 +0000
Message-ID: <437992.c3584481426@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3584481426
X-GitHub-Login: alexphanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've packaged the latest master stremio-linux-shell (the rewrite), this one seems to work perfectly. 4k streams are playing in full 4k, hardware decoding is also working on both my Nvidia and AMD system
> 
> ```
> inputs.nixohess.packages.${pkgs.stdenv.hostPlatform.system}.stremio-linux-shell
> ```
> 
> https://gitlab.com/fazzi/nixohess/-/blob/main/parts/pkgs/packages/stremio-linux-shell.nix

Hi, I am getting the following error. I tried to look at your repository, but I could not figure it out. Something with `pins` or `npins` or something.

```
error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "pins" at /nix/store/jspglm2g8jq1vbr052qzy4bin5dhy3av-source/packages/stremio-linux-shell.nix:14, did you mean "npins", "pdns" or "pies"?'
```
