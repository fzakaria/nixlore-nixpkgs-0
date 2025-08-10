From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypjlink2: init at 1.2.1
Date: Sun, 10 Aug 2025 05:37:26 +0000
Message-ID: <432426.rc2265122784@nixpkgs.nixlore.dev>
In-Reply-To: <432426.patch.49db9c55fb0b@nixpkgs.nixlore.dev>
References: <432426@nixpkgs.nixlore.dev> <432426.patch.49db9c55fb0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432426#discussion_r2265122784
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypjlink2/default.nix b/pkgs/development/python-modules/pypjlink2/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pypjlink"
> +  ];
> +
> +  meta = {
> +    description = "A python implementation of the PJLink protocol for controlling digital projectors";

```suggestion
    description = "Python implementation of the PJLink protocol for controlling digital projectors";
```
Not start with the definite or an indefinite article.
