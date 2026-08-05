From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Wed, 05 Aug 2026 14:52:10 +0000
Message-ID: <547171.rc3721595475@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3718916263@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3718916263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3721595475
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
> @@ -0,0 +1,341 @@
> [...]
> +        };
> +
> +        description = lib.mkOption {
> +          description = ''
> +            The description of the prompted value
> +          '';
> +          type = lib.types.str;
> +          default = name;

Hmm, fair enough. I forgot we had the name property (it doesn't seem to be used by anything right now). So I guess the idea is we'd pass both the name and description to the prompt script? Sounds good, I'll make the change soon.
