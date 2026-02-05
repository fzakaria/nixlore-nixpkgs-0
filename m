From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier: 0.61 -> 0.62
Date: Thu, 05 Feb 2026 20:02:43 +0000
Message-ID: <487359.rc2770923794@nixpkgs.nixlore.dev>
In-Reply-To: <487359.patch.4e570292fb11@nixpkgs.nixlore.dev>
References: <487359@nixpkgs.nixlore.dev> <487359.patch.4e570292fb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487359#discussion_r2770923794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
> @@ -50,6 +51,12 @@ stdenv.mkDerivation rec {
>    libipasir = callPackage ./libipasirglucose4 { };
>  
>    patches = [
> +    # The upstream fix for the input-files macro regression
> +    (fetchpatch {
> +      url = "https://github.com/acl2/acl2/commit/be39e7835f1c68008c17188d2f65eeaef61632fa.patch";
> +      sha256 = "sha256-pZ/r0vlyJz7ymYfrVtHDxsLdw0M/MJStBH42ZLO7Fs4=";

```suggestion
      hash = "sha256-pZ/r0vlyJz7ymYfrVtHDxsLdw0M/MJStBH42ZLO7Fs4=";
```
nit
