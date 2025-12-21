From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waybar-lyric: 0.12.2 -> 0.14.3
Date: Sun, 21 Dec 2025 15:42:53 +0000
Message-ID: <472931.rc2637905777@nixpkgs.nixlore.dev>
In-Reply-To: <472931.rc2637898333@nixpkgs.nixlore.dev>
References: <472931@nixpkgs.nixlore.dev> <472931.rc2637898333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472931#discussion_r2637905777
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -1,22 +1,38 @@
> [...]
>  
> -  vendorHash = "sha256-JpAlpTHPxPWHBCeegnUVYsM9LjUCuvfFd0JjQpCccaM=";
> +  vendorHash = "sha256-TeAZDSiww9/v3uQl8THJZdN/Ffp+FsZ3TsRStE3ndKA=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.Version=${finalAttrs.version}"

https://github.com/Nadim147c/forkpkgs/blob/68821cbe21059739bad496aaefbc456e7b4a178e/pkgs/by-name/wa/waybar-lyric/package.nix#L38-L40

already has `versionCheckHook`. Do I need to do something different?
