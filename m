From: "jim-ww" <jim-ww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 20:47:30 +0000
Message-ID: <476674.rc2659142565@nixpkgs.nixlore.dev>
In-Reply-To: <476674.rc2659100806@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev> <476674.rc2659100806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674#discussion_r2659142565
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      EOF
> +    '';
> +
> +    meta = with pkgs.lib; {
> +      description = "RetoSwap — P2P Monero decentralized exchange (DEX)";
> +      homepage = "https://retoswap.com";
> +      license = licenses.agpl3Only;
> +      maintainers = [];

Thanks for the review!
I’m still new to Nix and unfortunately can’t commit to maintaining this package long-term.
I’ve addressed all the review comments and updated the PR.
