From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 19:09:05 +0000
Message-ID: <449186.rc2411626761@nixpkgs.nixlore.dev>
In-Reply-To: <449186.rc2410478324@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev> <449186.rc2410478324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#discussion_r2411626761
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1547,6 +1547,7 @@ in
>              client_max_body_size ${cfg.maxUploadSize};
>              fastcgi_buffers 64 4K;
>              fastcgi_hide_header X-Powered-By;
> +            fastcgi_hide_header X-Robots-Tag;

Added a comment mentioning that.
