From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 18:13:29 +0000
Message-ID: <449089.rc2616450372@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2616378216@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2616378216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616450372
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -2,48 +2,90 @@
> [...]
> -    pyqt5
> -    qt5reactor
> -    sasmodels
> -    scipy
> -    setuptools
> +    platformdirs
> +    pybind11
> +    pylint

```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sasview-6.1.1-py3-none-any.whl
  - pylint not installed
```
