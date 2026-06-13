From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages/fused-effects: jailbreak because of too tight hedgedoc dep
Date: Sat, 13 Jun 2026 12:04:11 +0000
Message-ID: <531331.rc3407927801@nixpkgs.nixlore.dev>
In-Reply-To: <531331.rc3407902597@nixpkgs.nixlore.dev>
References: <531331@nixpkgs.nixlore.dev> <531331.rc3407902597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531331#discussion_r3407927801
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2492,6 +2492,9 @@ with haskellLib;
>    hs-opentelemetry-instrumentation-yesod = doJailbreak super.hs-opentelemetry-instrumentation-yesod;
>    hs-opentelemetry-utils-exceptions = doJailbreak super.hs-opentelemetry-utils-exceptions;
>  
> +  # Too strict bounds on hedgehog
> +  fused-effects = doJailbreak super.fused-effects;

done.
