From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earthbuild: init at 0.8.17
Date: Wed, 17 Jun 2026 20:18:51 +0000
Message-ID: <529806.rc3431183198@nixpkgs.nixlore.dev>
In-Reply-To: <529806.patch.1af6bf4a4f90@nixpkgs.nixlore.dev>
References: <529806@nixpkgs.nixlore.dev> <529806.patch.1af6bf4a4f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529806#discussion_r3431183198
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    tests.version = testers.testVersion {
> +      package = earthbuild;
> +      version = "v${finalAttrs.version}";
> +    };
> +  };
> +
> +  meta = {
> +    description = "Simple, fast, and consistent build system for containerized, reproducible builds. Community-maintained fork of Earthly.";

```suggestion
    description = "Simple, fast, and consistent build system for containerized, reproducible builds. Community-maintained fork of Earthly";
```
