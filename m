From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: refactor icon theme derivations
Date: Thu, 19 Mar 2026 15:22:35 +0000
Message-ID: <433107.rc2960802766@nixpkgs.nixlore.dev>
In-Reply-To: <433107.patch.0103601bcd86@nixpkgs.nixlore.dev>
References: <433107@nixpkgs.nixlore.dev> <433107.patch.0103601bcd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433107#discussion_r2960802766
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/oranchelo-icon-theme/package.nix b/pkgs/by-name/or/oranchelo-icon-theme/package.nix
> @@ -14,19 +14,22 @@ stdenvNoCC.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "OrancheloTeam";
>      repo = "oranchelo-icon-theme";
> -    rev = "v${version}";
> -    sha256 = "sha256-IDsZj/X9rFSdDpa3bL6IPEPCRe5GustPteDxSbfz+SA=";
> +    tag = "v${version}";
> +    hash = "sha256-IDsZj/X9rFSdDpa3bL6IPEPCRe5GustPteDxSbfz+SA=";

This is unrelated, it should be done in your refactor commit.
