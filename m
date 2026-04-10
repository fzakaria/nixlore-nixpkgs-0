From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Fri, 10 Apr 2026 07:49:14 +0000
Message-ID: <507545.rc3062902451@nixpkgs.nixlore.dev>
In-Reply-To: <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev> <507545.patch.6388dcb459ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#discussion_r3062902451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octobot-bin/package.nix b/pkgs/by-name/oc/octobot-bin/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  autoPatchelfHook,
> +  fetchurl,
> +  lib,
> +  openssl,
> +  stdenvNoCC,
> +  zlib,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {

```suggestion

stdenvNoCC.mkDerivation (finalAttrs: {
```
