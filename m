From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili-video-downloader: init at 0.2.1
Date: Sat, 11 Jul 2026 15:53:36 +0000
Message-ID: <508525.rc3564519083@nixpkgs.nixlore.dev>
In-Reply-To: <508525@nixpkgs.nixlore.dev>
References: <508525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508525#discussion_r3564519083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-video-downloader/package.nix b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    [Desktop Entry]
> +    Name=Bilibili Video Downloader
> +    Exec=bilibili-video-downloader
> +    Icon=bilibili-video-downloader
> +    Type=Application
> +    Terminal=false
> +    Categories=Video;
> +    EOF

Please use mkDesktopItem to create desktop items
