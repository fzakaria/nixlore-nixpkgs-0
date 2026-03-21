From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-money: init at 3.6.0
Date: Sat, 21 Mar 2026 20:31:08 +0000
Message-ID: <501852.rc2970180596@nixpkgs.nixlore.dev>
In-Reply-To: <501852.patch.7661b0c0e3e0@nixpkgs.nixlore.dev>
References: <501852@nixpkgs.nixlore.dev> <501852.patch.7661b0c0e3e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501852#discussion_r2970180596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-money/default.nix b/pkgs/development/python-modules/django-money/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-VxAKTtrbDMRhiLxqjVYt7pLGl0sy9F1iwswP/hxQ01k=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    certifi

```suggestion
    django
```
