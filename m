From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direvent: Fix on Darwin
Date: Thu, 13 Aug 2026 18:49:34 +0000
Message-ID: <523471.rc3778206857@nixpkgs.nixlore.dev>
In-Reply-To: <523471.rc3774890044@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev> <523471.rc3774890044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471#discussion_r3778206857
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direvent/package.nix b/pkgs/by-name/di/direvent/package.nix
> @@ -13,6 +15,17 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-DhbAtLPm92c+m08x2BqwEjatIvg1OFEvOy9Y+flv3Lc=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isDarwin [

Updated!
