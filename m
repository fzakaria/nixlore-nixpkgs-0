From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] casadi: 3.7.1 -> 3.7.2, drop abandoned clang_compiler interface, hpipm: unbreak casadi
Date: Tue, 30 Sep 2025 18:00:00 +0000
Message-ID: <447543.rc2392415792@nixpkgs.nixlore.dev>
In-Reply-To: <447543.patch.141759de4ebc@nixpkgs.nixlore.dev>
References: <447543@nixpkgs.nixlore.dev> <447543.patch.141759de4ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447543#discussion_r2392415792
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
> @@ -189,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "WITH_TINYXML" true)
>      (lib.cmakeBool "WITH_BUILD_DSDP" true) # not sure where this come from
>      (lib.cmakeBool "WITH_DSDP" true)
> -    (lib.cmakeBool "WITH_CLANG" true)
> +    (lib.cmakeBool "WITH_CLANG" false) # "has basically been abandonded for several years"

Worth linking upstream source for this info inline?

<https://github.com/casadi/casadi/issues/4225#issuecomment-3352552113>
