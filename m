From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Fri, 06 Feb 2026 20:18:25 +0000
Message-ID: <485453.rc2775858096@nixpkgs.nixlore.dev>
In-Reply-To: <485453.rc2766797650@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.rc2766797650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2775858096
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation/contracts.nix b/nixos/modules/misc/documentation/contracts.nix
> @@ -0,0 +1,82 @@
> [...]
> +          ```nix
> +          {
> +            options.<consumer>.<option> = lib.mkOption {
> +              type = lib.types.submodule {
> +                options = lib.contracts.<contracts>.mkConsumer {
> +                  // Fill out consumer option definitions
> +                };
> +              };

Agreed, I did that in the [latest commit](https://github.com/NixOS/nixpkgs/compare/0f2e463b3eef46c609b67fa08d383ea5b6be7971..3fb7107833d554c3884c449b040f245b5d0aa10b).
