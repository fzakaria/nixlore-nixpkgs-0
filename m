From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertubePlugins, peertubePlugins.akismet: init
Date: Wed, 31 Dec 2025 07:15:49 +0000
Message-ID: <474874.rc2654928566@nixpkgs.nixlore.dev>
In-Reply-To: <474874.patch.492c3bc9fd9a@nixpkgs.nixlore.dev>
References: <474874@nixpkgs.nixlore.dev> <474874.patch.492c3bc9fd9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474874#discussion_r2654928566
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/plugins/akismet/default.nix b/pkgs/by-name/pe/peertube/plugins/akismet/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sparseCheckout = [ "peertube-plugin-akismet" ];
> +    hash = "sha256-lz9qzSpz0z7R9bwWnYKVnZHvGJhMQLHS17jP/QzXIN8=";
> +  };
> +
> +  sourceRoot = "${finalAttrs.src.name}/peertube-plugin-akismet";
> +
> +  npmDepsHash = "sha256-cd/vCw2oP8lOEeg9LFj1Zh2Mmj+KKArFhtjd5G7hhTo=";
> +

Where is the update script?
