From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 05:20:19 +0000
Message-ID: <483099.rc2744643017@nixpkgs.nixlore.dev>
In-Reply-To: <483099.patch.20c8c8b0986d@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.patch.20c8c8b0986d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2744643017
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/build-fixes.patch b/pkgs/by-name/zo/zotero/build-fixes.patch
> @@ -0,0 +1,36 @@
> [...]
> +@@ -1041,6 +1031,7 @@ if [ $BUILD_LINUX == 1 ]; then
> + 		cp -RH "$CALLDIR/modules/zotero-libreoffice-integration/install" "$APPDIR/integration/libreoffice"
> + 		
> + 		# Copy icons
> ++		mkdir -p "$APPDIR/icons/"
> + 		cp "$CALLDIR/linux/icons/icon32.png" "$APPDIR/icons/"
> + 		cp "$CALLDIR/linux/icons/icon64.png" "$APPDIR/icons/"
> + 		cp "$CALLDIR/linux/icons/icon128.png" "$APPDIR/icons/"

How come upstream does not need this `mkdir`?
