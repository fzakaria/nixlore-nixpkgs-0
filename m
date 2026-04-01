From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 01 Apr 2026 12:59:16 +0000
Message-ID: <505221.rc3021945384@nixpkgs.nixlore.dev>
In-Reply-To: <505221.rc3021726846@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev> <505221.rc3021726846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#discussion_r3021945384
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

thanks, this is great 👍  wasn't aware about it this :)
