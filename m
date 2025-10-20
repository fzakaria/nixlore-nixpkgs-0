From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init dependencies
Date: Mon, 20 Oct 2025 22:30:35 +0000
Message-ID: <453976.rc2446274627@nixpkgs.nixlore.dev>
In-Reply-To: <453976.patch.30aa29b3c110@nixpkgs.nixlore.dev>
References: <453976@nixpkgs.nixlore.dev> <453976.patch.30aa29b3c110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453976#discussion_r2446274627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-cache-memoize/default.nix b/pkgs/development/python-modules/django-cache-memoize/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Django utility for a memoization decorator that uses the Django cache framework";
> +    homepage = "https://github.com/peterbe/django-cache-memoize";
> +    changelog = "https://github.com/peterbe/django-cache-memoize/blob/master/CHANGELOG.rst";

```suggestion
    changelog = "https://github.com/peterbe/django-cache-memoize/blob/${src.rev}/CHANGELOG.rst";
```
