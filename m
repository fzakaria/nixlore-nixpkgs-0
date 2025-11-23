From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-searchbox: init at 0.1.23
Date: Sun, 23 Nov 2025 14:10:50 +0000
Message-ID: <462781.rc2554106241@nixpkgs.nixlore.dev>
In-Reply-To: <462781.patch.3eff69762af9@nixpkgs.nixlore.dev>
References: <462781@nixpkgs.nixlore.dev> <462781.patch.3eff69762af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462781#discussion_r2554106241
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamlit-searchbox/default.nix b/pkgs/development/python-modules/streamlit-searchbox/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  dependencies = [ streamlit ];
> +

```suggestion

  doCheck = true;

  nativeCheckInputs = [ pytestCheckHook ];
```
