From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:12:28 +0000
Message-ID: <547171.rc3830448547@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820930298@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820930298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830448547
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/eval.py
> @@ -0,0 +1,81 @@
> [...]
> +    jsonify_source = f.read()
> +
> +
> +def evaluate_config(args: SecretsArgs) -> SecretsConfig:
> +    return SecretsConfig.from_jsom(evaluate_config_raw(args))
> +
> +
> +def evaluate_config_raw(args: SecretsArgs) -> Any:

this should be the backends job, not needed in the eval here?
