From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt-cli: init at 0.1.9
Date: Mon, 11 May 2026 16:08:45 +0000
Message-ID: <494391.rc3220373720@nixpkgs.nixlore.dev>
In-Reply-To: <494391.patch.90add3310f70@nixpkgs.nixlore.dev>
References: <494391@nixpkgs.nixlore.dev> <494391.patch.90add3310f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494391#discussion_r3220373720
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rt-cli/package.nix b/pkgs/by-name/rt/rt-cli/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
