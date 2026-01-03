From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aonsoku: 0.9.1 -> 0.10.2
Date: Sat, 03 Jan 2026 04:10:26 +0000
Message-ID: <473896.rc2658699029@nixpkgs.nixlore.dev>
In-Reply-To: <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
References: <473896@nixpkgs.nixlore.dev> <473896.patch.ef639063db02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473896#discussion_r2658699029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -1,68 +1,117 @@
> [...]
> +    Terminal=false
> +    Type=Application
> +    Categories=AudioVideo;Audio;Music;Player;
> +    StartupWMClass=Aonsoku
> +    EOF
> +
> +    # Validate desktop file
> +    desktop-file-validate $out/share/applications/aonsoku.desktop

Please use makeDesktopItem and copyDesktopItems instead
