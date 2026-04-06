From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.solarman-opendata: init at 0.0.3
Date: Mon, 06 Apr 2026 00:20:06 +0000
Message-ID: <506840.rc3037538080@nixpkgs.nixlore.dev>
In-Reply-To: <506840.patch.9ecae23b4bf9@nixpkgs.nixlore.dev>
References: <506840@nixpkgs.nixlore.dev> <506840.patch.9ecae23b4bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506840#discussion_r3037538080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solarman-opendata/default.nix b/pkgs/development/python-modules/solarman-opendata/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "solarman-opendata";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mLwvAs+RFaHXjOgMaIhKKTU4Dqzdu/pLtAwYc/B6oj4=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
