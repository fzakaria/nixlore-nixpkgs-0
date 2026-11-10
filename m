From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smb1r: init at 1.1-stable
Date: Tue, 10 Nov 2026 17:47:11 +0000
Message-ID: <576597.rc4528421391@nixpkgs.nixlore.dev>
In-Reply-To: <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
References: <576597@nixpkgs.nixlore.dev> <576597.patch.4ab5eccb5b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576597#discussion_r4528421391
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smb1r/package.nix b/pkgs/by-name/sm/smb1r/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    ln -s $out/share/smb1r/smb1r $out/bin
> +
> +    install -Dm644 icon.png $out/share/icons/hicolor/256x256/apps/smb1r.png
> +    install -Dm644 icon32.png $out/share/icons/hicolor/32x32/apps/smb1r.png

Should probably be `-Dm444`
