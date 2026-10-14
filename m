From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:22:59 +0000
Message-ID: <506976.rc4270115304@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270115304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +        GRADIENT_OIDC_DISCOVERY_URL = "https://id.example.com/.well-known/openid-configuration";
> +        GRADIENT_GC_INTERVAL_SECS = 600;
> +      };
> +      description = ''
> +        Environment variables of the Gradient server. The
> +        [configuration reference](https://github.com/wavelens/gradient) lists every variable and
> +        its default. `null` unsets a variable. Secrets belong in
> +        {option}`services.gradient.secrets`.

```suggestion
        Environment variables of the Gradient server.
        The [configuration reference](https://github.com/wavelens/gradient) lists every variable and its default.
        `null` can be used to unset a variable.
        Secrets belong into {option}`services.gradient.secrets`.
```
Please link the docs directly
