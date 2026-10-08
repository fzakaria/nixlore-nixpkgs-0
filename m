From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] cudaPackages: various component updates
Date: Thu, 08 Oct 2026 21:46:15 +0000
Message-ID: <570160.rc4224460755@nixpkgs.nixlore.dev>
In-Reply-To: <570160.patch.b227c7566a6d@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev> <570160.patch.b227c7566a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160#discussion_r4224460755
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
> @@ -156,6 +162,32 @@ buildRedist (
>        patchelf \
>          "''${!outputBin:?}/bin/trtexec" \
>          --add-needed libnvinfer_plugin.so.${majorVersion}
> +    ''

Very very sad.
