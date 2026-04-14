From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:42:39 +0000
Message-ID: <497465.rc3082920720@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3082465704@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3082465704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082920720
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +      buildPackages.bun
> +      buildPackages.copyDesktopItems
> +      buildPackages.installShellFiles
> +      buildPackages.makeBinaryWrapper
> +      buildPackages.node-gyp
> +      buildPackages.nodejs
> +      buildPackages.python3
> +      buildPackages.writableTmpDirAsHomeHook

BTW you can use https://github.com/Defelo/nixpkgs-review-gha to compile the package on darwin. But it is not perfect and sometimes hangs on forever...
