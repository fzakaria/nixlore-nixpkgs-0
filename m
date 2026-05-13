From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnote: init at 0.1.3
Date: Wed, 13 May 2026 05:55:05 +0000
Message-ID: <512095.rc3231830859@nixpkgs.nixlore.dev>
In-Reply-To: <512095.patch.726c36a210db@nixpkgs.nixlore.dev>
References: <512095@nixpkgs.nixlore.dev> <512095.patch.726c36a210db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512095#discussion_r3231830859
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nnote/package.nix b/pkgs/by-name/nn/nnote/package.nix
> @@ -0,0 +1,39 @@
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
`rec` is no longer preferred; use `finalAttrs` instead. See #315337.
