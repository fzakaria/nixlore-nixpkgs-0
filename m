From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: Allow multiarch builds to work
Date: Thu, 15 Jan 2026 12:51:08 +0000
Message-ID: <473267.rc2694265043@nixpkgs.nixlore.dev>
In-Reply-To: <473267.rc2692908174@nixpkgs.nixlore.dev>
References: <473267@nixpkgs.nixlore.dev> <473267.rc2692908174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473267#discussion_r2694265043
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
> @@ -139,17 +143,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "XRT_FEATURE_DEBUG_GUI" false)
> +    (lib.cmakeBool "XRT_FEATURE_WINDOW_PEEK" false)
> +    (lib.cmakeBool "XRT_FEATURE_SLAM" false)
> +    (lib.cmakeBool "XRT_MODULE_MONADO_CLI" false)
> +    (lib.cmakeBool "XRT_MODULE_MONADO_GUI" false)
> +    (lib.cmakeBool "XRT_MODULE_MERCURY_HANDTRACKING" false)
> +    (lib.cmakeBool "XRT_BUILD_SAMPLES" false)
>    ];

Added
