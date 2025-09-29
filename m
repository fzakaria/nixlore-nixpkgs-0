From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Mon, 29 Sep 2025 09:11:13 +0000
Message-ID: <440033.rc2387243765@nixpkgs.nixlore.dev>
In-Reply-To: <440033.r3278671073@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.r3278671073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2387243765
X-GitHub-Login: undefined-landmark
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

Maybe we can rename the executable to match the package name? Like so: https://github.com/undefined-landmark/nixpkgs/blob/29c17bf2cb4e9ba525a1fc82fcc45fecfce5a9d1/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix#L29
