From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent-exporter: init at 1.12.1
Date: Sun, 19 Oct 2025 07:35:04 +0000
Message-ID: <440033.rc2442809293@nixpkgs.nixlore.dev>
In-Reply-To: <440033.patch.2f6877f8ea8d@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev> <440033.patch.2f6877f8ea8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033#discussion_r2442809293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-s"
> +    "-X 'qbit-exp/app.version=v${finalAttrs.version}'"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A fast and lightweight Prometheus exporter for qBittorrent.";

```suggestion
    description = "Prometheus exporter for qBittorrent";
```
