From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.momongo: init at 0.1.5
Date: Tue, 30 Sep 2025 21:07:51 +0000
Message-ID: <447450.rc2392838365@nixpkgs.nixlore.dev>
In-Reply-To: <447450.patch.ca9ad858fb1e@nixpkgs.nixlore.dev>
References: <447450@nixpkgs.nixlore.dev> <447450.patch.ca9ad858fb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447450#discussion_r2392838365
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/momonga/default.nix b/pkgs/development/python-modules/momonga/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyserial
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
  ];
  
```
