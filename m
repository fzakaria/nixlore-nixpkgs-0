From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirocrew: init at 0.11.2
Date: Thu, 10 Sep 2026 16:43:30 +0000
Message-ID: <553381.rc3981414774@nixpkgs.nixlore.dev>
In-Reply-To: <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
References: <553381@nixpkgs.nixlore.dev> <553381.patch.ca17ae732692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553381#discussion_r3981414774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kirocrew/package.nix b/pkgs/by-name/ki/kirocrew/package.nix
> @@ -0,0 +1,170 @@
> [...]
> +  version = "0.4.1";
> +
> +  # Built from the release source tag rather than a prebuilt wheel, so that the
> +  # web dashboard is compiled from the committed website/ sources instead of
> +  # being trusted from the release artifact. The dashboard is built separately
> +  # (see passthru.frontend) and staged into src/kiro_crew/static/dist in preBuild,
> +  # where setup.py's BuildWithFrontend build_py step picks it up and copies it
> +  # into the wheel. Upstream does not publish to PyPI.

```suggestion
```
We also do not want to use the sdist from pypi
