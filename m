From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 12:27:32 +0000
Message-ID: <543303.rc3674186277@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3673409110@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3673409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3674186277
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      description = ''
> +        The rulest file to be used with bpfilter. Should be in a
> +        format that could be loaded with
> +        `bfcli ruleset set --from-file`.
> +      '';
> +    };
> +
> +    rulesetFlush = lib.mkOption {

okie
