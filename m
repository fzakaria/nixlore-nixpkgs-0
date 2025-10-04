From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 09:17:31 +0000
Message-ID: <448238.c3368062030@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3368062030
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that there are very few secret values in Immich configuration (just the OIDC secret and SMTP password), I'm not really a fan of this approach.
> 
> IMO a `replace-secret` approach, as I currently do ([code.tecosaur.net/tec/golgi/src/commit/568849ce/modules/immich.nix#L94-L104](https://code.tecosaur.net/tec/golgi/src/commit/568849ce/modules/immich.nix#L94-L104)), would be more appropriate.

I agree. A lot of modules use `envsubst` or a similar tool to facilitate injecting secrets into configs. (A `rg envsubst nixos/` in nixpkgs reveals quite a few examples)
