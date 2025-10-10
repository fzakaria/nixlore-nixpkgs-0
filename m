From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 08:51:01 +0000
Message-ID: <450285.rc2418977045@nixpkgs.nixlore.dev>
In-Reply-To: <450285.patch.f7a6455cc39f@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.patch.f7a6455cc39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2418977045
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -66,14 +66,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      hash = "sha256-+jArZueDqpJQKg3fKdJjeQQL+egyR6Zi6wqPMZoFgyk=";
>    };
>  
> -  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoPatches = [
> +    ./cargo-lock.patch
> +    ./web-cargo-lock.patch

Have these been sent upstream?
