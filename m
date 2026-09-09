From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voxtype: add HIP variant
Date: Wed, 09 Sep 2026 12:06:20 +0000
Message-ID: <557139.rc3968123599@nixpkgs.nixlore.dev>
In-Reply-To: <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
References: <557139@nixpkgs.nixlore.dev> <557139.patch.3bf333d7d465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557139#discussion_r3968123599
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -54,6 +58,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "voxtype";
>    version = "0.7.5";
>  
> +  __structuredAttrs = true;

This too I'd put in a separate commit.
