From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.18.4 -> 2.19.0
Date: Thu, 13 Nov 2025 12:43:35 +0000
Message-ID: <454533.rc2523329584@nixpkgs.nixlore.dev>
In-Reply-To: <454533.rc2520592511@nixpkgs.nixlore.dev>
References: <454533@nixpkgs.nixlore.dev> <454533.rc2520592511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454533#discussion_r2523329584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -168,10 +168,9 @@ python.pkgs.buildPythonApplication rec {
> [...]
>    pythonRelaxDeps = [
>      "django-allauth"
> -    "django-guardian"
> +    "django-cors-headers"
> +    "drf-spectacular-sidecar"
>      "filelock"
> -    "ocrmypdf"
> -    "rapidfuzz"

Yeah, probably. Maybe we should add an extra section with things to keep always.
