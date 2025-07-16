From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Wed, 16 Jul 2025 23:38:02 +0000
Message-ID: <425819.rc2211829369@nixpkgs.nixlore.dev>
In-Reply-To: <425819.rc2211371498@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.rc2211371498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2211829369
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    [Desktop Entry]
> +    Name=RapidRAW
> +    Exec=rapidraw
> +    Icon=rapidraw
> +    Type=Application
> +    Categories=Graphics;Photography;
> +    Comment=A blazingly-fast, non-destructive, and GPU-accelerated RAW image editor
> +    EOF

fixed! turns out tauri actually already runs that hook internally but since it has the wrong binary name it makes a duplicate
