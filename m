From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thokr: adopt
Date: Fri, 12 Jun 2026 22:19:18 +0000
Message-ID: <531168.rc3406512211@nixpkgs.nixlore.dev>
In-Reply-To: <531168.patch.a18ad2352337@nixpkgs.nixlore.dev>
References: <531168@nixpkgs.nixlore.dev> <531168.patch.a18ad2352337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531168#discussion_r3406512211
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thokr/package.nix b/pkgs/by-name/th/thokr/package.nix
> @@ -8,6 +8,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "thokr";
>    version = "0.4.1";
>  
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
>    src = fetchFromGitHub {
>      owner = "thatvegandev";

Mostly unrelated, but the repo is under `jrnxf/thokr` now.
