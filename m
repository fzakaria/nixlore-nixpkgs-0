From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] warp-plus: 1.2.6-unstable-2025-09-13 -> 1.2.6-unstable-2025-10-28
Date: Fri, 31 Oct 2025 08:18:04 +0000
Message-ID: <456918.rc2480475491@nixpkgs.nixlore.dev>
In-Reply-To: <456918.rc2479429015@nixpkgs.nixlore.dev>
References: <456918@nixpkgs.nixlore.dev> <456918.rc2479429015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456918#discussion_r2480475491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
> @@ -1,30 +1,32 @@
> [...]
> +    hash = "sha256-T0YTxQ7iciv5i7lw+bU00B6iYquzBwzYkAlOGZiKeWc=";
>    };
>  
>    vendorHash = "sha256-GmxiQk50iQoH2J/qUVvl9RBz6aIQp8RURqTzrl6NdCY=";
>  
>    ldflags = [
>      "-s"
>      "-w"

Thanks for the clear explanation, I will open a PR to add the -w flag in issue2md !
