From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Wed, 14 Oct 2026 11:05:12 +0000
Message-ID: <506976.rc4269952002@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r4269952002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
> @@ -0,0 +1,246 @@
> [...]
> +      gradient = lib.mkPackageOption pkgs "gradient" { };
> +      nix = lib.mkOption {
> +        type = lib.types.package;
> +        default = pkgs.gradient-nix;
> +        defaultText = lib.literalExpression "pkgs.gradient-nix";
> +        description = ''
> +          Nix package providing the {command}`nix` for system feature detection. The default is
> +          Gradient's Nix fork, matching the worker's embedded evaluator.

```suggestion
          Nix package providing the {command}`nix` for system feature detection.
          The default is Gradient's Nix fork, matching the worker's embedded evaluator.
```
