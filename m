From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-error-report-2: init at 0.4.2
Date: Wed, 18 Mar 2026 16:22:16 +0000
Message-ID: <500942.rc2954674251@nixpkgs.nixlore.dev>
In-Reply-To: <500942.rc2954466739@nixpkgs.nixlore.dev>
References: <500942@nixpkgs.nixlore.dev> <500942.rc2954466739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500942#discussion_r2954674251
X-GitHub-Login: SuperSandro2000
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
> +    changelog = "https://github.com/matmair/django-error-report-2/blob/${finalAttrs.src.tag}/CHANGELOG.md";

We could use https://github.com/matmair/django-error-report-2/releases/tag/0.4.2
