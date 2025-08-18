From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Mon, 18 Aug 2025 21:18:30 +0000
Message-ID: <430490.rc2283508322@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2283508322
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Restart = "always";
> +      };
> +    };
> +
> +  }
> +  // lib.optionalAttrs (options ? finit) {
> +
> +    finit.service = {

i understand your point and i think i said enough about experimental nature, can be removed if causes problems, proves the point of whether this modular service PR works... so i think quite simply we disagree on what we should do here

i like to be agreeable but i just don't see how the modular services proposal can practically move forward without PRs like this... i apologize but i don't think _i_ can simply revert this PR - i guess you'll have to be bold, revert it yourself, and live knowing i am highly disappointed if you *really* want to push your specific agenda forward

again... i am sorry we can't just come to an agreement on this 🙇‍♂️
