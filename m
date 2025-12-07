From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 21:55:27 +0000
Message-ID: <465130.rc2596635305@nixpkgs.nixlore.dev>
In-Reply-To: <465130@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2596635305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bugwarrior/package.nix b/pkgs/by-name/bu/bugwarrior/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      jinja2
> +      lockfile
> +      pydantic
> +      python-dateutil
> +      pytz
> +      requests
> +      taskw
> +      tomli

```suggestion
```
and add it to pythonRemoveDeps
