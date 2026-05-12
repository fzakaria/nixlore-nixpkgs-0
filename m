From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Tue, 12 May 2026 17:26:56 +0000
Message-ID: <518950.rc3228481603@nixpkgs.nixlore.dev>
In-Reply-To: <518950.rc3217068952@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev> <518950.rc3217068952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#discussion_r3228481603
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

Haha fair enough, my reasoning is mostly, if Odin ships it by default, we probably should do so as well
