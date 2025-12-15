From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 15 Dec 2025 00:21:13 +0000
Message-ID: <470797.rc2617628031@nixpkgs.nixlore.dev>
In-Reply-To: <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev> <470797.patch.e96fca22db96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#discussion_r2617628031
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
> @@ -38,9 +38,11 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "speech-dispatcher";
>    version = "0.12.1";
>  
> -  src = fetchurl {
> -    url = "https://github.com/brailcom/speechd/releases/download/${finalAttrs.version}/speech-dispatcher-${finalAttrs.version}.tar.gz";
> -    sha256 = "sha256-sUpSONKH0tzOTdQrvWbKZfoijn5oNwgmf3s0A297pLQ=";
> +  src = fetchFromGitHub {

This is already built from source. Generally, I prefer using the official upstream distribution method since that is likely the most tested.
