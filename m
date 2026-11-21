From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cadical: 3.0.1 -> 3.1.0 and fix darwin build
Date: Sat, 21 Nov 2026 13:38:35 +0000
Message-ID: <590499.rc4652771588@nixpkgs.nixlore.dev>
In-Reply-To: <590499.rc4631650640@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev> <590499.rc4631650640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499#discussion_r4652771588
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
>      rev = "rel-${finalAttrs.version}";
>      hash =
>        {
> -        "3.0.1" = "sha256-oHebG9VBtEnxmBpfP6A/f/UNIx2AXbLPs0NHPoNlZfY=";
> +        "3.1.0" = "sha256-yXS0sLkTDOlaOAovoot3omE8ylHk8mYD3y5CptXbCQc=";
>          "3.0.0" = "sha256-pymbSC6bwQQ0YCtJd3xWZiC22UEkFiKSLObSOnoQj9I=";

Well, I'll retain both, CBMC pins 3.0.0.
