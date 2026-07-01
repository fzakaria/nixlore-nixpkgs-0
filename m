From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjira: init at 2.19.2
Date: Wed, 01 Jul 2026 13:46:50 +0000
Message-ID: <504570.rc3506432463@nixpkgs.nixlore.dev>
In-Reply-To: <504570.patch.22a9ff976c18@nixpkgs.nixlore.dev>
References: <504570@nixpkgs.nixlore.dev> <504570.patch.22a9ff976c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504570#discussion_r3506432463
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjira/package.nix b/pkgs/by-name/la/lazyjira/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "lazyjira";
> +  version = "2.6.1";

```suggestion
  version = "2.6.1";
  __structuredAttrs = true;
```
