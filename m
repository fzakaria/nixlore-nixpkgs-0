From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpaste: Configure update script
Date: Fri, 25 Sep 2026 19:06:41 +0000
Message-ID: <563510.rc4107779738@nixpkgs.nixlore.dev>
In-Reply-To: <563510.rc4107153959@nixpkgs.nixlore.dev>
References: <563510@nixpkgs.nixlore.dev> <563510.rc4107153959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563510#discussion_r4107779738
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/fix-paths.patch b/pkgs/by-name/gp/gpaste/fix-paths.patch
> @@ -1,16 +0,0 @@
> [...]
> -index 830f5e0b..c8df0e11 100644
> ---- a/src/libgpaste/gpaste/gpaste-settings.c
> -+++ b/src/libgpaste/gpaste/gpaste-settings.c
> -@@ -1039,7 +1039,10 @@ create_g_settings (void)
> -     }
> -     else
> -     {
> --        return g_settings_new (G_PASTE_SETTINGS_NAME);

It looks like the code base has gone nuclear with LLM use, and I'm not a C developer, so I've no idea what or how to patch this. I think I'll just avoid using this software.
