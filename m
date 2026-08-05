From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 14:10:16 +0000
Message-ID: <547171.rc3721265290@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3719178128@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3719178128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721265290
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/README.md b/pkgs/by-name/ni/nixos-secrets/README.md
> @@ -0,0 +1,269 @@
> [...]
> +## Generator backends
> +
> +Generator backends are specified in a similar manner to prompt backends:
> +
> +```nix
> +{
> +  vars.generatorBackends.plain = {
> +    # ...

I made the example slightly larger for now, and added a comment pointing the reader to the `examples` directory for a full demonstration.
