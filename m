From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-pgrx: expose generic helper as separate file & use versionCheckHook
Date: Sat, 30 May 2026 19:05:22 +0000
Message-ID: <526051.rc3329172217@nixpkgs.nixlore.dev>
In-Reply-To: <526051.patch.61cc899a5433@nixpkgs.nixlore.dev>
References: <526051@nixpkgs.nixlore.dev> <526051.patch.61cc899a5433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526051#discussion_r3329172217
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/generic.nix b/pkgs/development/tools/rust/cargo-pgrx/generic.nix
> @@ -0,0 +1,72 @@
> [...]
> +  rustPlatform,
> +  fetchCrate,
> +  pkg-config,
> +  openssl,
> +  versionCheckHook,
> +}:
> +
> +lib.extendMkDerivation {

Does it make sense to use `lib.extendMkDerivation` in this case?
