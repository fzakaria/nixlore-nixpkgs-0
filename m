From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-snowflake-exporter: init at 0-unstable-2026-07-02
Date: Tue, 11 Aug 2026 15:36:52 +0000
Message-ID: <550203.rc3759390681@nixpkgs.nixlore.dev>
In-Reply-To: <550203.patch.c82d6c12d815@nixpkgs.nixlore.dev>
References: <550203@nixpkgs.nixlore.dev> <550203.patch.c82d6c12d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550203#discussion_r3759390681
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  vendorHash = "sha256-HvlZ5g1LqAoXuFuidmHCMTeFfivqUR2ryAh0hQayxnc=";
> +
> +  subPackages = [ "cmd/snowflake-exporter" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"

I'm guessing this is the same as YACE and can take other flags.
