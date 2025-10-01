From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 9.5.1 -> 9.11.8
Date: Wed, 01 Oct 2025 18:52:40 +0000
Message-ID: <446245.rc2395547669@nixpkgs.nixlore.dev>
In-Reply-To: <446245.patch.bb9ff85a590a@nixpkgs.nixlore.dev>
References: <446245@nixpkgs.nixlore.dev> <446245.patch.bb9ff85a590a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446245#discussion_r2395547669
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix b/pkgs/development/python-modules/snakemake-interface-scheduler-plugins/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # test_scheduler: No module named 'snakemake'
> +  # nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # enabledTestPaths = [ "tests/tests.py" ];
> +
> +  meta = {
> +    description = "Common functions and classes for Snakemake and its plugins";

```suggestion
    description = "Provides a stable interface for interactions between Snakemake and its scheduler plugins";
```
