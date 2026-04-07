From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.davey package init 0.1.5
Date: Tue, 07 Apr 2026 19:43:06 +0000
Message-ID: <507646.rc3047467062@nixpkgs.nixlore.dev>
In-Reply-To: <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
References: <507646@nixpkgs.nixlore.dev> <507646.patch.004b9fc66349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507646#discussion_r3047467062
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/davey/default.nix b/pkgs/development/python-modules/davey/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "davey";
> +    tag = "py-${version}";
> +    hash = "sha256-WR8OBYZXNxFfToVn0ZNkacZPN04w/y3tCK6/xCP50gI=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}";

```suggestion
    inherit (finalAttrs) pname version src;
```
