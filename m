From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 12:31:20 +0000
Message-ID: <572764.rc4241573257@nixpkgs.nixlore.dev>
In-Reply-To: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev> <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#discussion_r4241573257
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -102,52 +102,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ++ [
> +    # Just the missing CPackComponent reference sourced from this commit:
> +    # https://github.com/ROCm/rocm-systems/commit/86ee7b2eb2273adaf1181ef9a6b2091465c6f0c7
> +    ./0001-fix-missing-CPackComponent-cmake-include.patch
> +  ]
> +  ++ [
> +    # Can be removed when a release contains the changes found in this pr:
> +    # https://github.com/ROCm/rocm-systems/pull/4721

🤔 Branch merged to develop in late August. No releases contain these changes just yet.
