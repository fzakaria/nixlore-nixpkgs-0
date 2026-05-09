From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unsloth: fix build on aarch64-darwin
Date: Sat, 09 May 2026 08:45:33 +0000
Message-ID: <513504.rc3212861462@nixpkgs.nixlore.dev>
In-Reply-To: <513504.patch.aa2b431e25db@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev> <513504.patch.aa2b431e25db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504#discussion_r3212861462
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -122,6 +122,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>      scipy
>      timm
>      transformers
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [

Same
