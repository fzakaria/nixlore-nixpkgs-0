From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] music-assistant-desktop: add gst_all_1
Date: Thu, 20 Aug 2026 17:13:12 +0000
Message-ID: <554564.rc3823746562@nixpkgs.nixlore.dev>
In-Reply-To: <554564.patch.6776cca38c37@nixpkgs.nixlore.dev>
References: <554564@nixpkgs.nixlore.dev> <554564.patch.6776cca38c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554564#discussion_r3823746562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
> @@ -85,6 +86,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      dbus
>      glib-networking
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
> +    gst_all_1.gst-libav

```suggestion
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
```

based on https://github.com/NixOS/nixpkgs/pull/484972 and https://github.com/tauri-apps/tauri/issues/4642#issuecomment-1643229562
