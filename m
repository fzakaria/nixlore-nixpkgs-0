From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gelly: init at 0.11.0
Date: Wed, 17 Dec 2025 08:31:58 +0000
Message-ID: <471471.rc2626077377@nixpkgs.nixlore.dev>
In-Reply-To: <471471.rc2624987672@nixpkgs.nixlore.dev>
References: <471471@nixpkgs.nixlore.dev> <471471.rc2624987672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471471#discussion_r2626077377
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gelly/package.nix b/pkgs/by-name/ge/gelly/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  # Adapted from upstream's `justfile`
> +  postInstall = ''
> +    install -Dm644 resources/io.m51.Gelly.desktop $out/share/applications/io.m51.Gelly.desktop
> +    install -Dm644 resources/io.m51.Gelly.metainfo.xml $out/share/metainfo/io.m51.Gelly.metainfo.xml
> +    install -Dm644 resources/io.m51.Gelly.svg $out/share/icons/hicolor/scalable/apps/io.m51.Gelly.svg
> +
> +    # Use the gschemas location as specified in the glib hook

I've put that comment here by opposition of what upstream's [`justfile`](https://github.com/Fingel/gelly/blob/main/justfile) does, which uses a different location.
