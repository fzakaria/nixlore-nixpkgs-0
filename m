From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 09:49:39 +0000
Message-ID: <491124.rc2815962653@nixpkgs.nixlore.dev>
In-Reply-To: <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.patch.e5a7a5bb4224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2815962653
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  cargoHash = "sha256-p6VLVya8yw+a/ZVM4WP4Th8cScVDX1o89A9v+0+5vIQ=";
> +
> +  nativeBuildInputs = [
> +    git # Required by whisper.cpp cmake
> +    cmake
> +    clang
> +    pkg-config
> +    makeWrapper

Please use `makeBinaryWrapper`.

https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper

> Using the makeBinaryWrapper implementation is usually preferred, as it creates a tiny compiled wrapper executable, that ...
