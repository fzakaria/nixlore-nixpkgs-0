From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fff-c: init at 0.11.0
Date: Sat, 10 Oct 2026 22:54:15 +0000
Message-ID: <566135.rc4239493013@nixpkgs.nixlore.dev>
In-Reply-To: <566135.patch.0572ccb383a1@nixpkgs.nixlore.dev>
References: <566135@nixpkgs.nixlore.dev> <566135.patch.0572ccb383a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566135#discussion_r4239493013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fff-c/package.nix b/pkgs/by-name/ff/fff-c/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "C library and bindings for the fff file search engine";
> +    homepage = "https://github.com/dmtrKovalenko/fff";
> +    changelog = "https://github.com/dmtrKovalenko/fff/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/dmtrKovalenko/fff/releases/tag/${finalAttrs.src.tag}";
```
