From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 04 Oct 2026 19:53:05 +0000
Message-ID: <564353.rc4179080368@nixpkgs.nixlore.dev>
In-Reply-To: <564353.rc4116119353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.rc4116119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r4179080368
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/category-encoders/default.nix b/pkgs/development/python-modules/category-encoders/default.nix
> @@ -50,6 +50,22 @@ buildPythonPackage rec {
> [...]
> +    "test_missing_values"
> +    # sklearn.exceptions.NotFittedError: Estimator has to be fitted to return featureS...
> +    "test_feature_names_out"
> +    "test_hierarchy_with_scikit_learn_column_transformer"
> +    "test_sklearn_pandas_out_refit"
> +    # AssertionError
> +    "test_unknown_value"
> +

Done
