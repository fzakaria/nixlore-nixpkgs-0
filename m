From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt: 1.48 -> 1.49
Date: Fri, 31 Oct 2025 17:17:41 +0000
Message-ID: <430820.rc2482168243@nixpkgs.nixlore.dev>
In-Reply-To: <430820.rc2255735763@nixpkgs.nixlore.dev>
References: <430820@nixpkgs.nixlore.dev> <430820.rc2255735763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430820#discussion_r2482168243
X-GitHub-Login: kachick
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

I think the best and current reference for nixpkgs is here: :bowing_man: 

* `https://github.com/NixOS/nixpkgs/issues/346380`
* `https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2480371032`
