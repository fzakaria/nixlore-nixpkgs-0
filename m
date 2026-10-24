From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Sat, 24 Oct 2026 02:31:53 +0000
Message-ID: <564215.rc4365693085@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.53ad8668f969@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.53ad8668f969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4365693085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bioutils/default.nix b/pkgs/development/python-modules/bioutils/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  dependencies = [
> +    attrs
> +    requests
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
