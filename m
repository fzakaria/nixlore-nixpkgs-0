From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Tue, 18 Aug 2026 15:23:16 +0000
Message-ID: <547171.rc3805477158@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3785282802@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3785282802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3805477158
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
> @@ -0,0 +1,342 @@
> [...]
> +
> +        deploy = lib.mkOption {
> +          description = ''
> +            Whether the file should be deployed to the target machine. Disable
> +            this if the generated file is only used as an input to other
> +            generators.
> +
> +            This option is not currently used by the CLI.

That comment was outdated! Thanks for pointing it out.
