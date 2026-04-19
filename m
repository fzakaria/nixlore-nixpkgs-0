From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surrealdb-surrealkv: init at 2.6.1
Date: Sun, 19 Apr 2026 21:06:28 +0000
Message-ID: <510806.rc3107509746@nixpkgs.nixlore.dev>
In-Reply-To: <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
References: <510806@nixpkgs.nixlore.dev> <510806.patch.59f4a8c4ac6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510806#discussion_r3107509746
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

Should the surrealkv storage be built if the hasrocksdb is true ?
