From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picasim: init at 1.4.0
Date: Tue, 03 Nov 2026 19:59:22 +0000
Message-ID: <538579.rc4459784705@nixpkgs.nixlore.dev>
In-Reply-To: <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
References: <538579@nixpkgs.nixlore.dev> <538579.patch.f87824b975ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538579#discussion_r4459784705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picasim/package.nix b/pkgs/by-name/pi/picasim/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  # The Linux platform support lives on a branch that was never re-tagged.
> +  # Upstream's `v1.4.0` git tag (a1561069, 2026-02-18) is on a diverged line
> +  # that lacks `source/PicaSim/Platform/PlatformSDL.cpp` and
> +  # `linux_create_appimage.sh`, so the entire Linux build below would not even
> +  # apply. The Linux-capable tree is the "add-linux-platform" PR #8 merge at
> +  # 5b2c5871 (2026-05-16); upstream self-IDs as "Version 1.4.0" (VERSIONS.txt)

That sounds like we don't want to package this at all 😅
