From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kvrocks-exporter: init at 1.0.9
Date: Wed, 13 May 2026 08:44:45 +0000
Message-ID: <511657.rc3232753939@nixpkgs.nixlore.dev>
In-Reply-To: <511657.rc3232667440@nixpkgs.nixlore.dev>
References: <511657@nixpkgs.nixlore.dev> <511657.rc3232667440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511657#discussion_r3232753939
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix b/pkgs/by-name/pr/prometheus-kvrocks-exporter/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  kvrocks,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "kvrocks_exporter";

Both the repo and the binary use snake_case. Should we proactively change it to hyphenated? I noticed the redis exporter also uses snake_case.

https://github.com/NixOS/nixpkgs/blob/bfcfb3c201e00645bbc42a2960e0e5e490e4ff74/pkgs/by-name/pr/prometheus-redis-exporter/package.nix#L12
