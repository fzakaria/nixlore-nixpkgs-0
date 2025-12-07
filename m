From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.mypyllant: init at 0.9.9
Date: Sun, 07 Dec 2025 00:49:29 +0000
Message-ID: <467747.rc2595748658@nixpkgs.nixlore.dev>
In-Reply-To: <467747.rc2595312837@nixpkgs.nixlore.dev>
References: <467747@nixpkgs.nixlore.dev> <467747.rc2595312837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467747#discussion_r2595748658
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypyllant/default.nix b/pkgs/development/python-modules/mypyllant/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    aioresponses
> +    country-list
> +    freezegun
> +    pytest-asyncio
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
https://nixos.org/manual/nixpkgs/unstable/#testing-python-packages
