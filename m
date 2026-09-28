From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Mon, 28 Sep 2026 14:27:26 +0000
Message-ID: <565961.rc4123329495@nixpkgs.nixlore.dev>
In-Reply-To: <565961.rc4115325402@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev> <565961.rc4115325402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961#discussion_r4123329495
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -74,33 +88,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "--skip"
> +    "tera::tests::test_last_modified"
> +    # bootstrapping node-gyp through aube requires network access
> +    "--skip"
> +    "mise_binary_services_aube_node_gyp_bootstrap_trampoline"
> +    # we don't care about brew tests and a lot of them fails here
> +    "--skip"
> +    "system::packages::brew::cask::tests::"

same as above
