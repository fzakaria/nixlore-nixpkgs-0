From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pagefind: update wasm-bindgen-cli dependency to the latest version
Date: Fri, 10 Oct 2025 09:40:08 +0000
Message-ID: <450285.rc2419109607@nixpkgs.nixlore.dev>
In-Reply-To: <450285.rc2418977045@nixpkgs.nixlore.dev>
References: <450285@nixpkgs.nixlore.dev> <450285.rc2418977045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450285#discussion_r2419109607
X-GitHub-Login: mksafavi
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

No, but upstream main is actually updated to 0.2.100 but they haven't released a new version yet. I don't know about the other crates that are patched.
