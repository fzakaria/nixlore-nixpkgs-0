From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 13:03:02 +0000
Message-ID: <505221.rc3021966129@nixpkgs.nixlore.dev>
In-Reply-To: <505221.rc3021730032@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.rc3021730032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3021966129
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1082,6 +1059,14 @@ with haskellLib;
>    # https://github.com/poscat0x04/language-tl/pull/1
>    language-tl = doJailbreak super.language-tl;
> 
> +  hasql = dontCheck super.hasql; # tests need postgresql
> +  hasql-dynamic-statements = dontCheck super.hasql-dynamic-statements; # tests need postgresql
> +  hasql-listen-notify = doJailbreak super.hasql-listen-notify; # hasql <1.10 too tight
> +  hasql-notifications = dontCheck super.hasql-notifications; # tests need postgresql
> +  hasql-optparse-applicative = doJailbreak super.hasql-optparse-applicative; # hasql <1.10, hasql-pool <1.4 too tight

fair point, will file an issue 👍
