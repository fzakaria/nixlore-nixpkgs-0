From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:44:33 +0000
Message-ID: <553381.rc3981423353@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981423353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +    "cron-descriptor"
> +    "croniter"
> +    "cryptography"
> +  ];
> +
> +  # Stage the built dashboard into the tree the setuptools build reads. setup.py's
> +  # BuildWithFrontend(build_py) copies src/kiro_crew/static/dist into build_lib, so
> +  # the wheel (and thus the installed package) ships the dashboard.

```suggestion
  # Stage the built dashboard into the tree where upstream expects it
```
