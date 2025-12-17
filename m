From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelly: init at 0.11.0
Date: Wed, 17 Dec 2025 08:30:38 +0000
Message-ID: <471471.rc2626073531@nixpkgs.nixlore.dev>
In-Reply-To: <471471.rc2624986675@nixpkgs.nixlore.dev>
References: <471471@nixpkgs.nixlore.dev> <471471.rc2624986675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471471#discussion_r2626073531
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    pkg-config
> +    glib # for `glib-compile-resources` and `glib-compile-schemas`
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    dbus
> +    # Very important, so that gstreamer supports TLS

I've put that comment here knowingly, to be helpful if someone where to debug why their GStreamer HTTPS stream doesn't work.
