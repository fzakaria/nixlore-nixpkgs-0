From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-cli-zig: init at 0.3.5
Date: Tue, 03 Mar 2026 19:21:31 +0000
Message-ID: <493300.rc2880053869@nixpkgs.nixlore.dev>
In-Reply-To: <493300.rc2868107194@nixpkgs.nixlore.dev>
References: <493300@nixpkgs.nixlore.dev> <493300.rc2868107194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493300#discussion_r2880053869
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -659,7 +659,7 @@ mapAliases {
>    eww-wayland = throw "'eww-wayland' has been renamed to/replaced by 'eww'"; # Converted to throw 2025-10-27
>    f3d_egl = warnAlias "'f3d' now build with egl support by default, so `f3d_egl` is deprecated, consider using 'f3d' instead." f3d; # Added 2025-07-18
>    fabs = throw "'fabs' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
> -  fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17
> +  # fast-cli = throw "'fast-cli' has been removed because it was unmaintainable in nixpkgs"; # Added 2025-11-17

After consultation with @Lassulus and some others at the Berlin nix meetup, we decided to rename the package to `fast-cli-zig`
