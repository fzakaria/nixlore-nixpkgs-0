From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Tue, 27 Oct 2026 20:10:59 +0000
Message-ID: <579655.rc4393598772@nixpkgs.nixlore.dev>
In-Reply-To: <579655@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4393598772
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027201059.EV3BPSj1bnhdd6C0SAutgNSGV1l-G7s0z78dbb2c_II@z>

> diff --git a/pkgs/by-name/ti/tine-outliner/package.nix b/pkgs/by-name/ti/tine-outliner/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    dbus
> +    glib
> +    gtk3
> +    libsoup_3
> +    webkitgtk_4_1
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-good

I think `libayatana-appindicator` may be a dependency
