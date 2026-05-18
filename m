From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Mon, 18 May 2026 07:26:18 +0000
Message-ID: <518140.rc3257059738@nixpkgs.nixlore.dev>
In-Reply-To: <518140.rc3244833312@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.rc3244833312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3257059738
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3351,6 +3351,22 @@ with haskellLib;
>    stripe-concepts = doJailbreak super.stripe-concepts;
>    stripe-signature = doJailbreak super.stripe-signature;
>    stripe-wreq = doJailbreak super.stripe-wreq;
> +
> +  # 2026-05-10: Remove again, when hackage bump is recent enough
> +  botan-low = warnAfterVersion "0.2.0.1" (
> +    overrideCabal {

Done.
