From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Sun, 19 Jul 2026 11:00:20 +0000
Message-ID: <543303.rc3610418666@nixpkgs.nixlore.dev>
In-Reply-To: <543303.rc3609598287@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.rc3609598287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3610418666
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,417 @@
> [...]
> +      type = lib.types.bool;
> +      default = true;
> +      description = ''
> +        Whether to run `bfcli ruleset set` with `--dry-run` flag.
> +      '';
> +    };
> +
> +    rulsetFile = lib.mkOption {

my bad 😭
