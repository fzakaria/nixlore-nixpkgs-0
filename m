From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Sun, 22 Mar 2026 06:44:51 +0000
Message-ID: <494568.rc2971154457@nixpkgs.nixlore.dev>
In-Reply-To: <494568.rc2971113195@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.rc2971113195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2971154457
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  ldflags = [
> +    "-X main.BuildVersion=${finalAttrs.version}"
> +    "-X main.BuildCommitSha=unknown"
> +    "-X main.BuildDate=unknown"
> +  ];
> +
> +  nativeCheckInputs = [ kvrocksTestHook ];

Ref https://github.com/NixOS/nixpkgs/blob/038db58a4566b52823ea01efad8b623ec32246b0/pkgs/by-name/pr/prometheus-redis-exporter/package.nix#L30-L32
