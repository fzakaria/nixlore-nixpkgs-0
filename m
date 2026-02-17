From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 17:15:28 +0000
Message-ID: <491124.rc2818126611@nixpkgs.nixlore.dev>
In-Reply-To: <491124.rc2815962653@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.rc2815962653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2818126611
X-GitHub-Login: DuskyElf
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

It uses `wrapProgram` and not `makeWapper`, and it needs those extra `--prefix` argument
