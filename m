From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] downkyicore: init at 1.0.23
Date: Sat, 24 Jan 2026 04:41:59 +0000
Message-ID: <483252.rc2723616046@nixpkgs.nixlore.dev>
In-Reply-To: <483252.rc2723553707@nixpkgs.nixlore.dev>
References: <483252@nixpkgs.nixlore.dev> <483252.rc2723553707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483252#discussion_r2723616046
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/downkyicore/package.nix b/pkgs/by-name/do/downkyicore/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  + lib.optionalString stdenv.isLinux ''
> +    install -Dm644 DownKyi/Resources/favicon.ico $out/share/icons/hicolor/256x256/apps/downkyicore.ico
> +  ''
> +  + lib.optionalString stdenv.isDarwin ''
> +    app="$out/Applications/DownKyi.app"
> +    mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
> +
> +    cat > "$app/Contents/Info.plist" <<EOF

I mean write it outside of package.nix.
