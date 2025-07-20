From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: use availability check for systemd
Date: Sun, 20 Jul 2025 15:14:07 +0000
Message-ID: <426101.rc2217857718@nixpkgs.nixlore.dev>
In-Reply-To: <426101.rc2217691458@nixpkgs.nixlore.dev>
References: <426101@nixpkgs.nixlore.dev> <426101.rc2217691458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426101#discussion_r2217857718
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
> @@ -12,6 +12,7 @@
>    gst_all_1,
>    libvorbis,
>    libcap,
> +  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,

> something to discuss more broadly, rather than on individual PRs just applying the conventional pattern.

Fair enough.
