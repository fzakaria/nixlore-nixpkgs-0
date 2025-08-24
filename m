From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 14:36:43 +0000
Message-ID: <436466.rc2296687125@nixpkgs.nixlore.dev>
In-Reply-To: <436466.rc2296669325@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.rc2296669325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296687125
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      description = ''
> +        The group temporal runs as. Should be left at default unless
> +        you have very specific needs.
> +      '';
> +    };
> +
> +    extraFlags = lib.mkOption {
> +      description = "Extra command line options to pass to Temporal.";

I cannot find documentation on this at docs.temporal.io
