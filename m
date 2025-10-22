From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdmr: add maintainer juliabru
Date: Wed, 22 Oct 2025 10:30:21 +0000
Message-ID: <454503.rc2451537213@nixpkgs.nixlore.dev>
In-Reply-To: <454503.rc2451508063@nixpkgs.nixlore.dev>
References: <454503@nixpkgs.nixlore.dev> <454503.rc2451508063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454503#discussion_r2451537213
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdmr/package.nix b/pkgs/by-name/qd/qdmr/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
>      description = "GUI application and command line tool for programming DMR radios";
>      homepage = "https://dm3mat.darc.de/qdmr/";
>      license = lib.licenses.gpl3Plus;
> -    maintainers = with lib.maintainers; [ _0x4A6F ];
> +    maintainers = with lib.maintainers; [ _0x4A6F juliabru ];

The PR/commit title usually follows a pattern like `qdmr: add maintainer juliabru`
