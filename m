From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleos: init at 0.1.2
Date: Thu, 11 Dec 2025 00:17:20 +0000
Message-ID: <468753.rc2608658517@nixpkgs.nixlore.dev>
In-Reply-To: <468753.patch.5dc84589bb4d@nixpkgs.nixlore.dev>
References: <468753@nixpkgs.nixlore.dev> <468753.patch.5dc84589bb4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468753#discussion_r2608658517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleos/package.nix b/pkgs/by-name/ch/chameleos/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-zCAYEtDYJm9A+HC9M2XLtz47q+6dcBOVPgh4lmp4z/k=";
> +  };
> +
> +  cargoHash = "sha256-zBEu/T17W7dwz8jxnXm2NsHaVZo1wDFSW75yiYfRIoY=";
> +
> +  postPatch = ''
> +    substituteInPlace build.rs --replace '"git"' '"echo"'

```suggestion
    substituteInPlace build.rs --replace-fail '"git"' '"echo"'
```
