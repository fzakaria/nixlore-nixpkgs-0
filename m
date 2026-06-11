From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splitzip, splitzip: init at 0.3.0
Date: Thu, 11 Jun 2026 11:21:32 +0000
Message-ID: <530460.rc3395421851@nixpkgs.nixlore.dev>
In-Reply-To: <530460.patch.dd269f5023fd@nixpkgs.nixlore.dev>
References: <530460@nixpkgs.nixlore.dev> <530460.patch.dd269f5023fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530460#discussion_r3395421851
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splitzip/default.nix b/pkgs/development/python-modules/splitzip/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  optional-dependencies = {
> +    dev = [
> +      mypy
> +      pytest
> +      pytest-cov
> +      ruff
> +    ];
> +  };

Not needed.

```suggestion
```
