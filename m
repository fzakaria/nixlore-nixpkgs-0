From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Sat, 28 Feb 2026 08:36:40 +0000
Message-ID: <491124.rc2867247520@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2867247520
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,170 @@
> +{
> +  lib,
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  nix-update-script,
> +
> +  git,

```suggestion
  gitMinimal,
```
`gitMinimal` should be enough here.
