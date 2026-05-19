From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: 2.4 -> 2.6.1
Date: Tue, 19 May 2026 19:30:16 +0000
Message-ID: <520699.rc3269058584@nixpkgs.nixlore.dev>
In-Reply-To: <520699.rc3268962258@nixpkgs.nixlore.dev>
References: <520699@nixpkgs.nixlore.dev> <520699.rc3268962258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520699#discussion_r3269058584
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snagboot/package.nix b/pkgs/by-name/sn/snagboot/package.nix
> @@ -11,14 +11,14 @@
> [...]
>      owner = "bootlin";
>      repo = "snagboot";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-ZjN4k5prOoEdAT4z37XiHdnUgLsz3zeR3+0zxY+2420=";
> +    hash = "sha256-FOFvRzYk25M2P2T9TLRrhJDMyIe9troJ2DAP0at3aNY=";
>    };
>  
>    build-system = with python3Packages; [

Good catch — folded into the original commit: `kivy` is now in `dependencies` and `optional-dependencies` was removed. Verified `snagfactory --help` works. Thanks!
