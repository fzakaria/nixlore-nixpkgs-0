From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.14.1 -> 0.15.4
Date: Wed, 21 Jan 2026 21:47:31 +0000
Message-ID: <482422.rc2714466491@nixpkgs.nixlore.dev>
In-Reply-To: <482422.patch.65c73146aa7d@nixpkgs.nixlore.dev>
References: <482422@nixpkgs.nixlore.dev> <482422.patch.65c73146aa7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482422#discussion_r2714466491
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -169,6 +170,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      #   left: ElementEnd
>      #  right: Bytes([...])
>      "responses::tests::parse_responses"
> +    # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
> +    # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent

It'd be good to get this test running.
