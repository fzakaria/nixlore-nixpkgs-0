From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: update src and accept upstream versioning
Date: Sun, 14 Jun 2026 06:01:12 +0000
Message-ID: <520113.rc3409092413@nixpkgs.nixlore.dev>
In-Reply-To: <520113.rc3406217450@nixpkgs.nixlore.dev>
References: <520113@nixpkgs.nixlore.dev> <520113.rc3406217450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520113#discussion_r3409092413
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sink-rotate/package.nix b/pkgs/by-name/si/sink-rotate/package.nix
> @@ -5,22 +5,20 @@
> [...]
>  }:
> -let
> -  version = "2.3.0";
> -in
>  rustPlatform.buildRustPackage {
>    pname = "sink-rotate";
> -  inherit version;
> +  version = "0-unstable-2026-05-14";

Thanks

> If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning or tagging scheme - then the latest upstream version in the above schema should be 0

I think this project falls into this category. It's somewhat of an undefined case, yes. Somewhate subject to interpretation. The project had releases but now does not any more. What do you think?
