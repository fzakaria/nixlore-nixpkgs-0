From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mace-torch: init at 0.3.16
Date: Sun, 14 Jun 2026 23:45:53 +0000
Message-ID: <530757.rc3410451789@nixpkgs.nixlore.dev>
In-Reply-To: <530757.patch.89cf57284e70@nixpkgs.nixlore.dev>
References: <530757@nixpkgs.nixlore.dev> <530757.patch.89cf57284e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530757#discussion_r3410451789
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opt-einsum-fx/default.nix b/pkgs/development/python-modules/opt-einsum-fx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pythonImportsCheck = [ "opt_einsum_fx" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Einsum optimization using opt_einsum and PyTorch FX graph rewriting";

had graph rewriting been possible in 2021 then my phd would have taken a totally different trajectory :eyes:
