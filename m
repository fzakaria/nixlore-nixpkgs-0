From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sat, 09 Aug 2025 06:22:14 +0000
Message-ID: <432186.rc2264548799@nixpkgs.nixlore.dev>
In-Reply-To: <432186.patch.a25d8c548f15@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev> <432186.patch.a25d8c548f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#discussion_r2264548799
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openeo/default.nix b/pkgs/development/python-modules/openeo/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    xarray
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Open-EO";
> +    repo = "openeo-python-client";
> +    rev = "v${version}";
> +    sha256 = "sha256-zeUASaj1XbcH8NE2+AalH8Jc0tocwotKwJ5QAtrf0kE=";

```suggestion
    hash = "sha256-zeUASaj1XbcH8NE2+AalH8Jc0tocwotKwJ5QAtrf0kE=";
```
missed this one
