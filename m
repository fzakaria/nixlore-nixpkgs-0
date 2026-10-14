From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:19:26 +0000
Message-ID: <506976.rc4270083394@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4270083394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,536 @@
> [...]
> +    localWorker = lib.mkOption {
> +      type = lib.types.bool;
> +      default = cfg.worker.enable;
> +      defaultText = lib.literalExpression "config.services.gradient.worker.enable";
> +      description = ''
> +        Whether to register the {option}`services.gradient.worker` on this host automatically,
> +        with an ID from the hostname and a token and peers file from the first start. Members of
> +        the state-declared team `server` reach every new project, the local worker included.

```suggestion
        Whether to register the {option}`services.gradient.worker` on this host automatically,
        with an ID from the hostname and a token and peers file from the first start.
        Members of the state-declared `server` team are included in every new project.
```
