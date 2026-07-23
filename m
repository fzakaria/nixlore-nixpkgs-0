From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 18:05:11 +0000
Message-ID: <544859.rc3640309450@nixpkgs.nixlore.dev>
In-Reply-To: <544859.patch.a6d311758c80@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.patch.a6d311758c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640309450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -412,6 +412,7 @@ mapAliases {
>    oauth2 = throw "oauth2 has been removed as it is unmaintained"; # added 2025-05-16
>    oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
>    objax = throw "objax has been removed because the upstream project was archived."; # Added 2025-10-04
> +  ocrmypdf_16 = throw "'ocrmypdf_16' has been renamed to/replaced by 'ocrmypdf'"; # Added 2026-07-23

```suggestion
  ocrmypdf_16 = throw "'ocrmypdf_16' was removed because paperless-ngx no longer uses it"; # Added 2026-07-23
```
