From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-kvrocks-exporter: init at 1.0.9
Date: Wed, 13 May 2026 08:56:37 +0000
Message-ID: <511657.rc3232828732@nixpkgs.nixlore.dev>
In-Reply-To: <511657.rc3232667440@nixpkgs.nixlore.dev>
References: <511657@nixpkgs.nixlore.dev> <511657.rc3232667440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511657#discussion_r3232828732
X-GitHub-Login: wegank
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

`prometheus-redis-exporter` is not a new attribute name, though...

@Aleksanaa what do you think, since you were the one who introduced the rule in #340452?
