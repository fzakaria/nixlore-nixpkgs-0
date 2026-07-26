From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woxi: init at 0.2.0
Date: Sun, 26 Jul 2026 19:11:19 +0000
Message-ID: <545375.rc3653219980@nixpkgs.nixlore.dev>
In-Reply-To: <545375.patch.4b18d57bbdb8@nixpkgs.nixlore.dev>
References: <545375@nixpkgs.nixlore.dev> <545375.patch.4b18d57bbdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545375#discussion_r3653219980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "woxi";
> +  version = "0.2.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;

```suggestion
```
buildRustPackage does not have this
