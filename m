From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonflydb: 0.1.0 -> 1.34.2
Date: Sat, 25 Oct 2025 13:10:29 +0000
Message-ID: <452792.rc2462783486@nixpkgs.nixlore.dev>
In-Reply-To: <452792.patch.3974c53827d1@nixpkgs.nixlore.dev>
References: <452792@nixpkgs.nixlore.dev> <452792.patch.3974c53827d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452792#discussion_r2462783486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/croncpp/package.nix b/pkgs/by-name/cr/croncpp/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SBjNzy54OGEMemBp+c1gaH90Dc7ySL915z4E64cBWTI=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "A C++11/14/17 header-only cross-platform library for handling CRON expressions";

Description should not start with an A
