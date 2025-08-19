From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 19 Aug 2025 17:10:53 +0000
Message-ID: <430490.rc2285857488@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2285857488
X-GitHub-Login: Ma27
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

Just a few quick words since before I'll hide back into vacation: the entire discussion makes me think that this is the kind of feature an RFC would actually make sense on (instead of it being a place where randos complain about moderation such as 177/176 with the STC doing essentially a non-job because they are no proper governance body). Like, this is the kind of discussion that would've made sense on the first introduction. And yes, I know this is an experimental feature but again, we have a history of starting to use those in a very unhealthy way, so I remain skeptical that this is what may happen here as well (I'll consider it long-term damage done by flakes from now on).

That being said, I'm sufficiently OK to not invest time to push back (as I said before, as a maintainer of the PHP-subsystem, the only guarantee I'm willing to give currently is that this file remains syntactically valid and I'm actually kinda interested to see where this is going).

However, if finit-based things get anywhere near a tested-set for Hydra, I'll change my stance very quickly.
