From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Thu, 02 Oct 2025 20:15:46 +0000
Message-ID: <448005.rc2399956594@nixpkgs.nixlore.dev>
In-Reply-To: <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2399956594
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
`finalAttrs` is prefered over `rec`, reason why here https://github.com/NixOS/nixpkgs/issues/315337
