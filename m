From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sat, 11 Oct 2025 08:30:57 +0000
Message-ID: <440033.rc2422612784@nixpkgs.nixlore.dev>
In-Reply-To: <440033.patch.2f6877f8ea8d@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.patch.2f6877f8ea8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2422612784
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A fast and lightweight Prometheus exporter for qBittorrent.";
> +    homepage = "https://github.com/martabal/qbittorrent-exporter";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;

Just out of curiosity, is this package limited to unix?
