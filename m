From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Sun, 10 Aug 2025 21:08:44 +0000
Message-ID: <432529.rc2265441362@nixpkgs.nixlore.dev>
In-Reply-To: <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.patch.972d1c9898a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2265441362
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/contracts/secret.nix b/nixos/modules/contracts/secret.nix
> @@ -0,0 +1,123 @@
> [...]
> +      };
> +    };
> +
> +    behaviorTest = { providerRoot, extraModules ? [] }: {
> +      nodes.machine = { config, ... }: {
> +        imports = extraModules;
> +
> +        options.test = {

You could move these to the test's top level if you prefer.
The test framework is also module-based.
