From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sbv: fix broken; disable tests
Date: Tue, 24 Feb 2026 03:18:27 +0000
Message-ID: <492320.rc2844264387@nixpkgs.nixlore.dev>
In-Reply-To: <492320.rc2838264667@nixpkgs.nixlore.dev>
References: <492320@nixpkgs.nixlore.dev> <492320.rc2838264667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492320#discussion_r2844264387
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1046,6 +1046,7 @@ with haskellLib;
>    rethinkdb = dontCheck super.rethinkdb;
>    Rlang-QQ = dontCheck super.Rlang-QQ;
>    sai-shape-syb = dontCheck super.sai-shape-syb;
> +  sbv = dontCheck super.sbv; # https://hydra.nixos.org/build/233210414 at 2023-09-02

Good point, I just blindly copied other entries, that did the same thing, I've fix it up now.
