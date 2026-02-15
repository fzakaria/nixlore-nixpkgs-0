From: "TheNarratorsFrevor" <TheNarratorsFrevor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_nvidia-x11:_fix_nvidia-open_build_on_linux_6.19?= =?utf-8?q?_based_on_the_CachyOS_=E2=80=A6?=
Date: Sun, 15 Feb 2026 00:04:30 +0000
Message-ID: <490123.rc2808136923@nixpkgs.nixlore.dev>
In-Reply-To: <490123.rc2808133601@nixpkgs.nixlore.dev>
References: <490123@nixpkgs.nixlore.dev> <490123.rc2808133601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490123#discussion_r2808136923
X-GitHub-Login: TheNarratorsFrevor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -1,68 +1,67 @@
> [...]
> +, patchFlags ? null
> +, patches ? [ ]
> +, patchesOpen ? [ ]
> +, preInstall ? null
> +, postInstall ? null
> +, broken ? false
> +, brokenOpen ? broken
> +,

Ah ffs. My editor probably ran nix fmt on it. I'm sorry, I didn't notice.
I'll fix it as soon as possible.
