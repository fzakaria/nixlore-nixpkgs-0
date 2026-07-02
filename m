From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Thu, 02 Jul 2026 19:32:15 +0000
Message-ID: <534663.rc3515645277@nixpkgs.nixlore.dev>
In-Reply-To: <534663.patch.43ea0ebc2ffb@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev> <534663.patch.43ea0ebc2ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#discussion_r3515645277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/briefcase/default.nix b/pkgs/development/python-modules/briefcase/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +    tenacity
> +    tomli-w
> +    truststore
> +    wheel
> +  ]
> +  ++ lib.optionals (pythonOlder "3.11") [
> +    tomli
> +  ]

```suggestion
```
We do not support these
