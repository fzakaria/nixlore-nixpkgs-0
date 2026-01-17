From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.exllamav2: init at 0.3.2; python3Packages.exllamav3: init at 0.0.20
Date: Sat, 17 Jan 2026 21:13:29 +0000
Message-ID: <481121.rc2701585098@nixpkgs.nixlore.dev>
In-Reply-To: <481121.patch.75b6cf208226@nixpkgs.nixlore.dev>
References: <481121@nixpkgs.nixlore.dev> <481121.patch.75b6cf208226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481121#discussion_r2701585098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exllamav3/default.nix b/pkgs/development/python-modules/exllamav3/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  pythonRelaxDeps = [
> +    "pydantic" # Wants 2.11.0 but nixpkgs has 2.12.4
> +  ];
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
