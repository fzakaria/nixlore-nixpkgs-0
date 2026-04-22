From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Wed, 22 Apr 2026 00:57:38 +0000
Message-ID: <510806.rc3121029627@nixpkgs.nixlore.dev>
In-Reply-To: <510806.rc3107509746@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.rc3107509746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3121029627
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
> @@ -21,19 +29,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildFeatures = [
> +    "allocator"
> +    "allocation-tracking"
> +    "http"
> +    "scripting"
> +    "storage-mem"
> +    "storage-surrealcs"
> +    "storage-surrealkv"

Can we just add a comment there as to why this is. It makes sense when you explain it, but its good to document so It can potentially be fixed.
