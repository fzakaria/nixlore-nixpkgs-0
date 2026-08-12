From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pysctp: init at 0.7.3; python3Packages.cryptomobile: init at 0-unstable-2025-08-30; python3Packages.pycrate: init at 0.8.1; qcsuper: init at 2.1.3
Date: Wed, 12 Aug 2026 12:19:44 +0000
Message-ID: <551581.rc3766324425@nixpkgs.nixlore.dev>
In-Reply-To: <551581.patch.d84c7ac23c4d@nixpkgs.nixlore.dev>
References: <551581@nixpkgs.nixlore.dev> <551581.patch.d84c7ac23c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551581#discussion_r3766324425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysctp/default.nix b/pkgs/development/python-modules/pysctp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ lksctp-tools ];
> +
> +  pythonImportsCheck = [ "sctp" ];
> +
> +  # running the tests fails with OSError: [Errno 93] Protocol not supported

```suggestion
  # running the tests fails with OSError: [Errno 93] Protocol not supported
  doCheck = false;
```
