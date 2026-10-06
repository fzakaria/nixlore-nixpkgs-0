From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 3.2.1 -> 3.3.0
Date: Tue, 06 Oct 2026 15:32:57 +0000
Message-ID: <570797.rc4197283477@nixpkgs.nixlore.dev>
In-Reply-To: <570797.rc4194774238@nixpkgs.nixlore.dev>
References: <570797@nixpkgs.nixlore.dev> <570797.rc4194774238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570797#discussion_r4197283477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -162,14 +157,17 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>        whoosh-compat
>        zxing-cpp
>      ]
> +    ++ celery.optional-dependencies.redis
>      ++ django-allauth.optional-dependencies.mfa
>      ++ django-allauth.optional-dependencies.socialaccount
>      ++ gotenberg-client.optional-dependencies.httpx
> +    ++ ocrmypdf.optional-dependencies.heic or [ ]

Yeah, we can remove `or [ ]` on staging once this is merged.
