From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fmd-server: init module
Date: Mon, 28 Sep 2026 17:42:53 +0000
Message-ID: <553969.rc4125272419@nixpkgs.nixlore.dev>
In-Reply-To: <553969.patch.b737d5f5e79d@nixpkgs.nixlore.dev>
References: <553969@nixpkgs.nixlore.dev> <553969.patch.b737d5f5e79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553969#discussion_r4125272419
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fmd-server.nix b/nixos/modules/services/web-apps/fmd-server.nix
> @@ -0,0 +1,101 @@
> [...]
> +        See [the documentation](https://fmd-foss.org/docs/fmd-server/installation/configuration)
> +        for more information.
> +
> +        Use {option}`services.fmd-server.environmentFile` to specify secrets.
> +      '';
> +      default = { };
> +      type = format.type;
> +    };

Could you add a small `example` with common options? Like `PortInsecure` and `RegistrationToken._secret` (if we end up doing what I said in my other comment)
