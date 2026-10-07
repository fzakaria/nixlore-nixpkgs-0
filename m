From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Wed, 07 Oct 2026 14:45:00 +0000
Message-ID: <570459.rc4208334302@nixpkgs.nixlore.dev>
In-Reply-To: <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev> <570459.patch.fa04572db54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459#discussion_r4208334302
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
> @@ -55,29 +58,46 @@ buildPythonPackage rec {
> [...]
> +    "test_stable_with_log_prob_param_fit"
> +  ];
> +
>    meta = {
>      description = "Library for probabilistic modeling and inference";
>      homepage = "http://pyro.ai";
> -    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${version}";
> +    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.src.tag}";
```
