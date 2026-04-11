From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-switch: init at 5.3.0
Date: Sat, 11 Apr 2026 08:31:26 +0000
Message-ID: <508555.rc3067793621@nixpkgs.nixlore.dev>
In-Reply-To: <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
References: <508555@nixpkgs.nixlore.dev> <508555.patch.9cf19b255f3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508555#discussion_r3067793621
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,48 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
