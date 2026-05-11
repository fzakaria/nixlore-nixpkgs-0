From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Mon, 11 May 2026 07:39:08 +0000
Message-ID: <518950.rc3217068952@nixpkgs.nixlore.dev>
In-Reply-To: <518950.patch.0f2bf59b4a9e@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev> <518950.patch.0f2bf59b4a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#discussion_r3217068952
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -5,6 +5,8 @@
>    makeBinaryWrapper,
>    which,
>    nix-update-script,
> +  wgpu-native,
> +  useWgpu ? false,

nitpick but in https://github.com/NixOS/nixpkgs/pull/501570 we're using "enableX" for these so I'd prefer that. Also IMHO this should be enabled by default
