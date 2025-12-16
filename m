From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Tue, 16 Dec 2025 16:32:53 +0000
Message-ID: <470887.rc2623973913@nixpkgs.nixlore.dev>
In-Reply-To: <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2623973913
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TheWisker";
> +    repo = "Cavasik";
> +    tag = "v${version}";
> +    hash = "sha256-O8rFtqzmDktXKF3219RAo1yxqjfPm1qkHhAyoT7N8AU=";
> +  };
> +
> +  pyproject = false;

```suggestion
  inherit pname version;

  pyproject = false; # Built with meson

  src = fetchFromGitHub {
    owner = "TheWisker";
    repo = "Cavasik";
    tag = "v${version}";
    hash = "sha256-O8rFtqzmDktXKF3219RAo1yxqjfPm1qkHhAyoT7N8AU=";
  };
```
