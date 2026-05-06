From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.1
Date: Wed, 06 May 2026 23:20:14 +0000
Message-ID: <510770.rc3198087207@nixpkgs.nixlore.dev>
In-Reply-To: <510770.patch.eea170616fb6@nixpkgs.nixlore.dev>
References: <510770@nixpkgs.nixlore.dev> <510770.patch.eea170616fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510770#discussion_r3198087207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isocodes/default.nix b/pkgs/development/python-modules/isocodes/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    hash = "sha256-xayFWmml1Op/m1eB8X1sD3CQXTjpJBgsJjyKAPnblKI=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

We want to run the tests
```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

```
