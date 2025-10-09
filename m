From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Thu, 09 Oct 2025 21:51:39 +0000
Message-ID: <440033.rc2418034628@nixpkgs.nixlore.dev>
In-Reply-To: <440033.rc2387243765@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.rc2387243765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2418034628
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent-exporter/package.nix b/pkgs/by-name/qb/qbittorrent-exporter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "A fast and lightweight Prometheus exporter for qBittorrent.";
> +    homepage = "https://github.com/martabal/qbittorrent-exporter";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ typedrat ];
> +    mainProgram = "qbit-exp";

This feels like a step too far to me.
