From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Tue, 13 Jan 2026 11:26:03 +0000
Message-ID: <471712.rc2685986133@nixpkgs.nixlore.dev>
In-Reply-To: <471712.rc2682824260@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.rc2682824260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2685986133
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  netgen-vlsi,
> +  verilator,
> +  ruby,
> +  klayout,
> +}:
> +
> +let
> +  inherit (python3Packages) libparse-python;

Because I'm still a beginner at this. :facepalm: 
Deleted.
