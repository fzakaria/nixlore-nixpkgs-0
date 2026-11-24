From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cadical: 3.0.1 -> 3.1.0 and fix darwin build
Date: Tue, 24 Nov 2026 23:27:59 +0000
Message-ID: <590499.rc4687961992@nixpkgs.nixlore.dev>
In-Reply-To: <590499.patch.5a958a002e5e@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev> <590499.patch.5a958a002e5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499#discussion_r4687961992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
>      rev = "rel-${finalAttrs.version}";
>      hash =
>        {
> +        "3.1.0" = "sha256-yXS0sLkTDOlaOAovoot3omE8ylHk8mYD3y5CptXbCQc=";

Do we need all those versions?
