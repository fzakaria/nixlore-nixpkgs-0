From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless-ngx: 2.19.6 -> 2.20.0
Date: Thu, 11 Dec 2025 01:44:37 +0000
Message-ID: <464405.rc2608829248@nixpkgs.nixlore.dev>
In-Reply-To: <464405.rc2595706668@nixpkgs.nixlore.dev>
References: <464405@nixpkgs.nixlore.dev> <464405.rc2595706668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464405#discussion_r2608829248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -168,11 +168,10 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    "django-cors-headers"
> -    "drf-spectacular-sidecar"
> -    "filelock"
> -    "ocrmypdf"
> +    "python-dotenv"
>      "redis"
> +    # requested by maintainer
> +    "ocrmypdf"

I check them from time to time and only add the ones still required back. As seen in this PR, we actually downgraded some dependencies without even knowing it.
