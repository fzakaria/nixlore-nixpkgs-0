From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon-desktop: fix loongarch64-linux build
Date: Sun, 06 Dec 2026 15:46:26 +0000
Message-ID: <598029.rc4817500042@nixpkgs.nixlore.dev>
In-Reply-To: <598029.rc4817421331@nixpkgs.nixlore.dev>
References: <598029@nixpkgs.nixlore.dev> <598029.rc4817421331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598029#discussion_r4817500042
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
> @@ -23,6 +23,8 @@
>    libxkbfile,
>    wrapGAppsHook3,
>    glib,
> +  # ERROR: Problem encountered: bubblewrap sandbox is not supported on loongarch64
> +  enableBubblewrap ? !stdenv.hostPlatform.isLoongArch64,

Sure, done.
