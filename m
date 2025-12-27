From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 27 Dec 2025 02:23:20 +0000
Message-ID: <472797.rc2648816832@nixpkgs.nixlore.dev>
In-Reply-To: <472797.rc2648785087@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.rc2648785087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2648816832
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
>    fetchFromGitHub,
>  }:
>  
> -buildGoModule rec {
> +buildGoModule {
>    pname = "mop";
> -  version = "1.0.0";
> +  version = "unstable-2025-12-20";

I've somehow missed these guidelines until now. TIL. Thank you!!
