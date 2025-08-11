From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docstrfmt: init at 1.10.0
Date: Mon, 11 Aug 2025 21:38:14 +0000
Message-ID: <432865.rc2268081436@nixpkgs.nixlore.dev>
In-Reply-To: <432865.patch.8bc9bb67992d@nixpkgs.nixlore.dev>
References: <432865@nixpkgs.nixlore.dev> <432865.patch.8bc9bb67992d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432865#discussion_r2268081436
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docstrfmt/package.nix b/pkgs/by-name/do/docstrfmt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "docstrfmt"
> +  ];
> +
> +  meta = {
> +    description = "A formatter for reStructuredText";

```suggestion
    description = "Formatter for reStructuredText";
```
nit
