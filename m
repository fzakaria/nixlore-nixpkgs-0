From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt: 1.48 -> 1.49
Date: Wed, 06 Aug 2025 03:28:06 +0000
Message-ID: <430820.rc2255774783@nixpkgs.nixlore.dev>
In-Reply-To: <430820.rc2255735763@nixpkgs.nixlore.dev>
References: <430820@nixpkgs.nixlore.dev> <430820.rc2255735763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430820#discussion_r2255774783
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -15,22 +15,21 @@
> [...]
>    sourceRoot = "${finalAttrs.src.name}/src";
>  
> -  vendorHash = "sha256-HvtQFoAK4+DX2Mwzf5f39tTnxJcH7Dox/otlvPVczeA=";
> +  vendorHash = "sha256-0fEy/YuZa7dENfL3y+NN4SLWYwOLmXqHHJEiU37AkX4=";
>  
>    ldflags = [
>      "-s"
> -    "-w"

I will revert it then. And update the license: https://github.com/Picocrypt/Picocrypt/commit/0cbeab04b6268c008f8ed79154ee480339964250
