From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-error-report-2: init at 0.4.2
Date: Thu, 19 Mar 2026 14:33:33 +0000
Message-ID: <500942.rc2960492104@nixpkgs.nixlore.dev>
In-Reply-To: <500942.patch.de81f4537e41@nixpkgs.nixlore.dev>
References: <500942@nixpkgs.nixlore.dev> <500942.patch.de81f4537e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500942#discussion_r2960492104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-error-report-2/default.nix b/pkgs/development/python-modules/django-error-report-2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "error_report" ];
> +
> +  meta = {
> +    description = "Log/View Django server errors";
> +    homepage = "https://github.com/matmair/django-error-report-2";
> +    changelog = "https://github.com/matmair/django-error-report-2/releases/tag//${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/matmair/django-error-report-2/releases/tag/${finalAttrs.src.tag}";
```
