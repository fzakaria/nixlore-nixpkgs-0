From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 15:01:10 +0000
Message-ID: <483099.rc2746698509@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2746658809@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2746658809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746698509
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,329 @@
> [...]
> +    python3
> +    zip
> +    unzip
> +    xz
> +    gawk
> +    rsync
> +    copyDesktopItems
> +    wrapGAppsHook4

That's right, I also have this issue on my end. It looks like `org.gtk.Settings.FileChooser.gschema.xml` is provided by `gtk3` but not `gtk4`.
