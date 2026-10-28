From: "georgkrause" <georgkrause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Wed, 28 Oct 2026 08:56:39 +0000
Message-ID: <579655.rc4398616789@nixpkgs.nixlore.dev>
In-Reply-To: <579655.rc4393598772@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev> <579655.rc4393598772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4398616789
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

It is indeed if we want to build without `--no-bundle`. I applied it and added the dep.
