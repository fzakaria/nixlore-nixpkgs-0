From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 09:24:52 +0000
Message-ID: <432529.rc2266131563@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2265434160@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2265434160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2266131563
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
> @@ -0,0 +1,154 @@
> [...]
> +      and define the `meta`, `input` and `output` options.
> +      The `consumer` and `provider` options will then be setup automatically
> +      and contain respectively the type of a consumer and provider
> +      of this new contract.
> +
> +      To use the `<name>` contract, create an option with either the
> +      `config.contracts.<name>.consumer` or `config.contracts.<name>.provider`
> +      type.

Indeed create is vague, _declare_ seems more appropriate: one would declare an option with the type `config.contracts.<name>.consumer` since that is of type `optionType`. Do you see another word?
