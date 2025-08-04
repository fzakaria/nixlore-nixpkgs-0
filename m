From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 10:36:28 +0000
Message-ID: <430180.rc2251088654@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251088654
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symfpu/package.nix b/pkgs/by-name/sy/symfpu/package.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "(concrete or symbolic) implementation of IEEE-754 / SMT-LIB floating-point";
> +    description = "Implementation of the SMT-LIB / IEEE-754 operations in terms of bit-vector operations";

```suggestion
    description = "Implementation of SMT-LIB / IEEE-754 operations in terms of bit-vector operations";
```
