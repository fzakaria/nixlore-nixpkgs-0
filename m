From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fast-cli-zig: init at 0.3.5
Date: Mon, 02 Mar 2026 15:15:34 +0000
Message-ID: <493300.rc2873010563@nixpkgs.nixlore.dev>
In-Reply-To: <493300.rc2868107194@nixpkgs.nixlore.dev>
References: <493300@nixpkgs.nixlore.dev> <493300.rc2868107194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493300#discussion_r2873010563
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

@SuperSandro2000  Is it the correct way to just remove that? Or do we need some mitigation that people who have fast-cli in their configuration? I figured that when they update from 25.11, it could be surprising to have a different tool installed under that same name.
