From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 02.02.02.56 -> 02.03.01.51
Date: Thu, 30 Oct 2025 00:43:59 +0000
Message-ID: <452510.rc2476095173@nixpkgs.nixlore.dev>
In-Reply-To: <452510.patch.e08b831e1a92@nixpkgs.nixlore.dev>
References: <452510@nixpkgs.nixlore.dev> <452510.patch.e08b831e1a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452510#discussion_r2476095173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -163,6 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DDEP_WX_GTK3=ON"
>      "-DSLIC3R_BUILD_TESTS=0"
>      "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK"
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Can we patch the code instead to not hardcode this forever?
