From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fasd: reinit at 2.0.0
Date: Mon, 24 Aug 2026 13:30:11 +0000
Message-ID: <555799.rc3843903948@nixpkgs.nixlore.dev>
In-Reply-To: <555799.patch.ccdf2c0f9133@nixpkgs.nixlore.dev>
References: <555799@nixpkgs.nixlore.dev> <555799.patch.ccdf2c0f9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555799#discussion_r3843903948
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fasd/package.nix b/pkgs/by-name/fa/fasd/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
We try to use this pattern on new (and retroactively on old) packages.
