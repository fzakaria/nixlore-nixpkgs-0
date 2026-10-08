From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] swift: 6.2.4 -> 6.3.3
Date: Thu, 08 Oct 2026 13:07:44 +0000
Message-ID: <565702.rc4219309463@nixpkgs.nixlore.dev>
In-Reply-To: <565702.patch.297e02573170@nixpkgs.nixlore.dev>
References: <565702@nixpkgs.nixlore.dev> <565702.patch.297e02573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565702#discussion_r4219309463
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -0,0 +1,277 @@
> [...]
> +
> +              dpi=${dpis[$idx]}
> +              dpi_x=$(@cut@ -dx -f1 <<< $dpi)
> +              dpi_y=$(@cut@ -dx -f2 <<< $dpi)
> +
> +              pts_x=$((dim_x * 7200 / dpi_x))
> +              pts_y=$((dim_y * 7200 / dpi_y))
> +              if [[ "${pts_x: -2}" = "00" && "${pts_x: -2}" = "00" ]]; then

typo?
