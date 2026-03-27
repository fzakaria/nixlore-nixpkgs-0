From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-sslserver: init at 0.15
Date: Fri, 27 Mar 2026 16:30:32 +0000
Message-ID: <504012.rc3001979714@nixpkgs.nixlore.dev>
In-Reply-To: <504012.patch.dd7d4256625e@nixpkgs.nixlore.dev>
References: <504012@nixpkgs.nixlore.dev> <504012.patch.dd7d4256625e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504012#discussion_r3001979714
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-sslserver/default.nix b/pkgs/development/python-modules/django-sslserver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    django
> +  ];
> +
> +  # No tests on upstream
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A SSL-enabled development server for Django";

```suggestion
    description = "SSL-enabled development server for Django";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
