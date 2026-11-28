From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/oauth2-proxy-multi: init
Date: Sat, 28 Nov 2026 08:15:13 +0000
Message-ID: <576051.rc4726156624@nixpkgs.nixlore.dev>
In-Reply-To: <576051.rc4725613382@nixpkgs.nixlore.dev>
References: <576051@nixpkgs.nixlore.dev> <576051.rc4725613382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576051#discussion_r4726156624
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2-proxy-multi.nix b/nixos/modules/services/security/oauth2-proxy-multi.nix
> @@ -0,0 +1,417 @@
> [...]
> +      type = lib.types.nullOr lib.types.str;
> +      description = ''
> +        If kanidm is used as an oauth2 provider, this can be set to the domain kanidm manages. If this is set, `settings.oidc-issuer-url` is set accordingly for every client.
> +      '';
> +    };
> +
> +    common = lib.mkOption {
> +      description = "Settings globally applied to all oauth2-proxy clients. Overridden by per-client settings.";

Oh, I wasn't aware. What would that look like in a configuration?
