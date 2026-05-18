From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] botan3: 3.11.1 -> 3.12.0; haskellPackages.botan-low: 0.1.0.0 -> 0.2.0.1; haskellPackages.botan-bindings: 0.2.0.0 -> 0.3.0.0
Date: Mon, 18 May 2026 07:26:08 +0000
Message-ID: <518140.rc3257058687@nixpkgs.nixlore.dev>
In-Reply-To: <518140.rc3244834534@nixpkgs.nixlore.dev>
References: <518140@nixpkgs.nixlore.dev> <518140.rc3244834534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518140#discussion_r3257058687
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3351,6 +3351,22 @@ with haskellLib;
> [...]
>    stripe-wreq = doJailbreak super.stripe-wreq;
> +
> +  # 2026-05-10: Remove again, when hackage bump is recent enough
> +  botan-low = warnAfterVersion "0.2.0.1" (
> +    overrideCabal {
> +      version = "0.2.0.1";
> +      sha256 = "sha256-yC+GJDNO58TIc197Mgn/vqpt4fY3YghLhJfmGkQjsxk=";
> +    } super.botan-low

Thanks for your suggestion, applied now.
