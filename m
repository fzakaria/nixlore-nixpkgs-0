From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] octodns: 1.15.0 -> 1.21.1
Date: Wed, 05 Aug 2026 10:40:00 +0000
Message-ID: <505165.rc3719889551@nixpkgs.nixlore.dev>
In-Reply-To: <505165.patch.94954dc690b9@nixpkgs.nixlore.dev>
References: <505165@nixpkgs.nixlore.dev> <505165.patch.94954dc690b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505165#discussion_r3719889551
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octodns/providers/ovh/package.nix b/pkgs/by-name/oc/octodns/providers/ovh/package.nix
> @@ -20,6 +21,14 @@ buildPythonPackage rec {
>      hash = "sha256-XNwrne+NTriByEmP9JGGWcymDT42lryWtSEcuGdJiXU=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Fix SSHFP fingerprint type and length mismatches
> +      url = "https://github.com/octodns/octodns-ovh/pull/65.patch";

and here
