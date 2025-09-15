From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma-applet-resources-monitor: init at 3.1.1
Date: Mon, 15 Sep 2025 05:58:34 +0000
Message-ID: <443059.rc2347947420@nixpkgs.nixlore.dev>
In-Reply-To: <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
References: <443059@nixpkgs.nixlore.dev> <443059.patch.b48ae6214252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443059#discussion_r2347947420
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix b/pkgs/by-name/pl/plasma-applet-resources-monitor/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  kdePackages,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
a bit more convenient: you can see exactly where attrs come from + you can reuse implicit attrs
