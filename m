From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] grist-core: init at 1.7.19
Date: Fri, 25 Sep 2026 10:30:28 +0000
Message-ID: <566754.rc4103664797@nixpkgs.nixlore.dev>
In-Reply-To: <566754.rc4102885549@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev> <566754.rc4102885549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754#discussion_r4103664797
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,241 @@
> [...]
> +      };
> +    };
> +
> +    meta = {
> +      maintainers = with lib.maintainers; [
> +        sinavir
> +      ];
> +      description = "Grist is the evolution of spreadsheets";

Drop the "grist is a" bit, per nixpkgs guidelines. Even this suggestion sounds awkward ("sits between"?); "Relational spreadsheet tool" or similar would suffice
