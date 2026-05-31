From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghr-cli: init at 0.8.1
Date: Sun, 31 May 2026 14:07:26 +0000
Message-ID: <525169.rc3330333007@nixpkgs.nixlore.dev>
In-Reply-To: <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
References: <525169@nixpkgs.nixlore.dev> <525169.patch.3f2566326544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525169#discussion_r3330333007
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghr-cli/package.nix b/pkgs/by-name/gh/ghr-cli/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  gitMinimal,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`finalAttrs` is prefered over rec. Just don't forget to close the parenthesis
