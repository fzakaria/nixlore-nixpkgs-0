From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rewaita: 1.0.8 ->1.1.0; python3Packages.fortune: init at 1.1.2
Date: Wed, 31 Dec 2025 16:48:50 +0000
Message-ID: <474571.rc2655645149@nixpkgs.nixlore.dev>
In-Reply-To: <474571.patch.6b54ed2540c7@nixpkgs.nixlore.dev>
References: <474571@nixpkgs.nixlore.dev> <474571.patch.6b54ed2540c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474571#discussion_r2655645149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-XEWO1B+o0p7mpHprvbdBgfSQrqPuUTaotulcP3FS/Mg=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  meta = {
> +    description = "A rewrite of fortune in python";

```suggestion
    description = "Rewrite of fortune in python";
```
