From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 25.1.7 -> 25.2.0
Date: Thu, 17 Jul 2025 15:46:30 +0000
Message-ID: <425843.rc2213709486@nixpkgs.nixlore.dev>
In-Reply-To: <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev> <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843#discussion_r2213709486
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -44,62 +44,53 @@
> [...]
> -    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
> -      "tegra" # Nvidia Tegra SoCs
> -      "v3d" # Broadcom VC5 (Raspberry Pi 4)
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isx86 [
> -      "crocus" # Intel legacy, x86 only
> -      "i915" # Intel extra legacy, x86 only
> -    ],

Would be nice for this to be split into multiple commits — this change makes sense, but it's not strictly related to the version update, is it?
