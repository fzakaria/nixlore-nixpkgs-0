From: "ErmitaVulpe" <ErmitaVulpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-downloader: init at 0.12.1
Date: Mon, 09 Feb 2026 16:59:28 +0000
Message-ID: <488785.rc2783607198@nixpkgs.nixlore.dev>
In-Reply-To: <488785.rc2783596345@nixpkgs.nixlore.dev>
References: <488785@nixpkgs.nixlore.dev> <488785.rc2783596345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488785#discussion_r2783607198
X-GitHub-Login: ErmitaVulpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-downloader/package.nix b/pkgs/by-name/su/surge-downloader/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "surge";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FRuVgj0GXLfvy7Dj272XQO6cs2D8ePQ/PcGMZNUaxfo=";
> +  };
> +
> +  vendorHash = "sha256-IGVt/HanZHglYSZ8WASrzqvTZZtK/bJpJzXNVqSqUfE=";
> +
> +  # tests are mostly stress-tests

No, they run a benchmark, that at least on my laptop takes around 90 secs
