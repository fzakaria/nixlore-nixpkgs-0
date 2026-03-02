From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Mon, 02 Mar 2026 14:59:55 +0000
Message-ID: <484792.rc2872923374@nixpkgs.nixlore.dev>
In-Reply-To: <484792.rc2871147480@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev> <484792.rc2871147480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#discussion_r2872923374
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/roctracer/default.nix b/pkgs/development/rocm-modules/roctracer/default.nix
> @@ -19,7 +19,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "roctracer";
> -  version = "7.1.1";
> +  version = "7.2.0";

Yeah, this happens regularly. The old and new tag point to the same commit.
