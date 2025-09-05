From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Fri, 05 Sep 2025 05:44:26 +0000
Message-ID: <439978.rc2324156069@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2324156069
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,37 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  ...
> +}:
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation {
```
You're not reusing any attrs
