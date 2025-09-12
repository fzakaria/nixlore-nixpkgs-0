From: "elopez" <elopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.2.6 -> 2.2.7
Date: Fri, 12 Sep 2025 13:19:17 +0000
Message-ID: <442246.rc2344244488@nixpkgs.nixlore.dev>
In-Reply-To: <442246.rc2344237587@nixpkgs.nixlore.dev>
References: <442246@nixpkgs.nixlore.dev> <442246.rc2344237587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442246#discussion_r2344244488
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -3,24 +3,34 @@
> [...]
> +  patches = [
> +    # Fix build with GHC 9.10
> +    # https://github.com/crytic/echidna/pull/1446
> +    (fetchpatch {
> +      url = "https://github.com/crytic/echidna/commit/1b498bdb8c86d8297aa34de8f48b6dce2f4dd84d.patch";
> +      hash = "sha256-JeKPv2Q2gIt1XpI81XPFu80/x8QcOI4k1QN/mTf+bqk=";
> +    })
> +  ];

@wolfgangwalther just merged it upstream, the URL should be stable now 👍
