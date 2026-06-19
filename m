From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.supervision: init at 0.29.0.post0
Date: Fri, 19 Jun 2026 06:27:35 +0000
Message-ID: <533190.rc3440645466@nixpkgs.nixlore.dev>
In-Reply-To: <533190.patch.028f415adeb6@nixpkgs.nixlore.dev>
References: <533190@nixpkgs.nixlore.dev> <533190.patch.028f415adeb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533190#discussion_r3440645466
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeprecate/default.nix b/pkgs/development/python-modules/pydeprecate/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "pyDeprecate";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-M3h5m+MqUYl8902YUqKqPfLpZXF3yQjlXP8f0ehnHds=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
