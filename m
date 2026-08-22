From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdisplay: init at 0.2.5; lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 18:23:54 +0000
Message-ID: <555371.rc3836706506@nixpkgs.nixlore.dev>
In-Reply-To: <555371.patch.5ffdc3add563@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev> <555371.patch.5ffdc3add563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371#discussion_r3836706506
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsdisplay/package.nix b/pkgs/by-name/ls/lsdisplay/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchPypi,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```
