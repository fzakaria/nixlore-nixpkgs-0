From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update ghc914 attribute to ghc-9.14.2
Date: Fri, 04 Dec 2026 13:07:27 +0000
Message-ID: <597156.rc4800196718@nixpkgs.nixlore.dev>
In-Reply-To: <597156.rc4799163092@nixpkgs.nixlore.dev>
References: <597156@nixpkgs.nixlore.dev> <597156.rc4799163092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597156#discussion_r4800196718
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
> @@ -84,17 +84,30 @@ with haskellLib;
> [...]
> +      ]
> +      (
> +        appendPatches [
> +          # Adapt to the ActivationAnn/Activation changes in GHC 9.14.2
> +          # https://github.com/alanz/ghc-exactprint/pull/146
> +          (pkgs.fetchpatch {
> +            name = "ghc-exactprint-ghc-9.14.2.patch";
> +            url = "https://github.com/alanz/ghc-exactprint/commit/b952abe53adb0d0fbf1333cb6f9dc3a2abe67a6c.patch";

Done.
