From: "rprospero" <rprospero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Thu, 06 Nov 2025 14:04:53 +0000
Message-ID: <449089.rc2499087554@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.14e381d071d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2499087554
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -2,48 +2,89 @@
> [...]
> -    pyqt5
> -    qt5reactor
> -    sasmodels
> -    scipy
> -    setuptools
> +    platformdirs
> +    pybind11
> +    pylint

```suggestion
    pylint
    pyside6
```

Adding this line in fixes the issue with sasview not finding PySide
