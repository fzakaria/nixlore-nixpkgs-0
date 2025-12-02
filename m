From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: 3.3.0-unstable-2025-07-17 -> 3.7.0-unstable-2025-12-02
Date: Tue, 02 Dec 2025 10:56:54 +0000
Message-ID: <466855.rc2580669876@nixpkgs.nixlore.dev>
In-Reply-To: <466855.rc2580453709@nixpkgs.nixlore.dev>
References: <466855@nixpkgs.nixlore.dev> <466855.rc2580453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466855#discussion_r2580669876
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -2,27 +2,30 @@
> [...]
>    openssl,
>    rust-jemalloc-sys,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "hayabusa-sec";
> -  version = "3.3.0-unstable-2025-07-17";
> +  version = "3.7.0-unstable-2025-11-22";

I was asking what is the rationale of using `3.7.0-unstable-2025-11-22` instead of `3.7.0`, because there is only one commit between the two, which is updating the readme.
