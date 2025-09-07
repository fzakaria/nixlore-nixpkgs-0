From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.colorize-pinyin: init at 2.1.1
Date: Sun, 07 Sep 2025 05:31:26 +0000
Message-ID: <440688.rc2328517929@nixpkgs.nixlore.dev>
In-Reply-To: <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
References: <440688@nixpkgs.nixlore.dev> <440688.patch.df39ffcf5ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440688#discussion_r2328517929
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colorize-pinyin/default.nix b/pkgs/development/python-modules/colorize-pinyin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-0qqa2uUOqaLVkEJxDugwtQIKF8Ba5cRVeGww4oS+j7k=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ ];

```suggestion
```
no need to specify, if there's none
