From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sat, 11 Oct 2025 10:30:33 +0000
Message-ID: <440033.rc2422717992@nixpkgs.nixlore.dev>
In-Reply-To: <440033.rc2422612784@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.rc2422612784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2422717992
X-GitHub-Login: typedrat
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

Not entirely sure, that's just what I put by default tbh
