From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.MIP: fix broken, disable tests
Date: Tue, 06 Jan 2026 16:00:25 +0000
Message-ID: <474911.rc2665421711@nixpkgs.nixlore.dev>
In-Reply-To: <474911.rc2664115422@nixpkgs.nixlore.dev>
References: <474911@nixpkgs.nixlore.dev> <474911.rc2664115422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474911#discussion_r2665421711
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1002,6 +1008,7 @@ with haskellLib;
>    lvmrun = disableHardening [ "format" ] (dontCheck super.lvmrun);
>    matplotlib = dontCheck super.matplotlib;
>    milena = dontCheck super.milena;
> +  MIP = dontCheck super.MIP; # https://github.com/msakai/haskell-MIP/issues/87

Yup! I'll keep an eye on this and remove it once `0.2.0.1` lands.
