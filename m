From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayvr: 26.7.1 -> 26.8.0, fix xwayland-satellite executable path, fix uidev
Date: Mon, 10 Aug 2026 06:26:52 +0000
Message-ID: <550990.rc3747111798@nixpkgs.nixlore.dev>
In-Reply-To: <550990.patch.22fead9e5f25@nixpkgs.nixlore.dev>
References: <550990@nixpkgs.nixlore.dev> <550990.patch.22fead9e5f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550990#discussion_r3747111798
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
> @@ -17,25 +18,35 @@
> [...]
>    stdenv,
>    testers,
> +  vulkan-loader,
> +  wayland,
>    wayvr,
>    withOpenVR ? !stdenv.hostPlatform.isAarch64,
> +  xwayland-satellite,
>  }:

Nit: While args are sorted alphabrtically, I'd prefer to put build options (withOpenVR) at the end, after all build inputs.
