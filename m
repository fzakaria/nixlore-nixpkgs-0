From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 24 Aug 2025 01:42:07 +0000
Message-ID: <427944.rc2296429896@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2296429896
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -124,28 +172,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    #   sha256 = "sha256-oj1loBEuqzuMihOKoN0wR92Wo25AshN5MpBuTq/9TMw=";
> +    #   url = "https://github.com/GZGavinZhao/clr/commit/f675b9b46d9f7bb8e003f4f47f616fa86a0b7a5e.patch";
> +    # })
> +    # (fetchpatch {
> +    #   # [PATCH] improve hipamd isa compatibility check
> +    #   sha256 = "sha256-1Qq/tEnk6vP1hF8U9r5PP3PHQlB6mGLE4YfHSS1Lk8Y=";
> +    #   url = "https://github.com/GZGavinZhao/clr/commit/e7dacf3a49b5ee7ffc5f9f334c616cc2067126c5.patch";
> +    # })

commented isa compat patches
