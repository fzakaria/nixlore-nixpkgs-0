From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.10.0 -> 2.11.0
Date: Thu, 06 Aug 2026 10:23:25 +0000
Message-ID: <549717.rc3727952697@nixpkgs.nixlore.dev>
In-Reply-To: <549717.rc3727361640@nixpkgs.nixlore.dev>
References: <549717@nixpkgs.nixlore.dev> <549717.rc3727361640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549717#discussion_r3727952697
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
> @@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    zigBuildFlags = [
>      "--system"
> -    "zig-system-dir"
> +    "/build/source/zig-system-dir"

#549828
