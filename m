From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecopcr: fix source URL to forge.metabarcoding.org
Date: Fri, 02 Oct 2026 22:13:54 +0000
Message-ID: <567966.rc4170257819@nixpkgs.nixlore.dev>
In-Reply-To: <567966.patch.73e633c3eaa1@nixpkgs.nixlore.dev>
References: <567966@nixpkgs.nixlore.dev> <567966.patch.73e633c3eaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567966#discussion_r4170257819
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecopcr/package.nix b/pkgs/by-name/ec/ecopcr/package.nix
> @@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.0.1";
>  
>    src = fetchurl {
> -    url = "https://git.metabarcoding.org/obitools/ecopcr/-/archive/ecopcr_v${finalAttrs.version}/ecopcr-ecopcr_v${finalAttrs.version}.tar.gz";
> -    hash = "sha256-ssvWpi7HuuRRAkpqqrX3ijLuBqM3QsrmrG+t7/m6fZA=";
> +    url = "https://forge.metabarcoding.org/obitools/ecopcr/archive/ecopcr_v${finalAttrs.version}.tar.gz";
> +    hash = "sha256-05jtOMt6Y7T1JUmImNFblkaZn2Ju7T1dioTeRMYfTrc=";
>    };

can you use fetchFromGitea?
