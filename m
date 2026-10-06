From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 3.2.1 -> 3.3.0
Date: Tue, 06 Oct 2026 12:10:49 +0000
Message-ID: <570797.rc4195054053@nixpkgs.nixlore.dev>
In-Reply-To: <570797.rc4194774238@nixpkgs.nixlore.dev>
References: <570797@nixpkgs.nixlore.dev> <570797.rc4194774238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570797#discussion_r4195054053
X-GitHub-Login: SuperSandro2000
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

So we send a PR to staging after this one to take this out, since we have it with #569525 already there?
