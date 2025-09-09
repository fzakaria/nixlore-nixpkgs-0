From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapp-thumbnailers: init at 1.2.8
Date: Tue, 09 Sep 2025 17:32:08 +0000
Message-ID: <428135.rc2334314403@nixpkgs.nixlore.dev>
In-Reply-To: <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
References: <428135@nixpkgs.nixlore.dev> <428135.patch.b3ad4503a867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428135#discussion_r2334314403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xapp-thumbnailers/package.nix b/pkgs/by-name/xa/xapp-thumbnailers/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  xapp,
> +
> +  dcraw,
> +  gimp,
> +  libjxl,
> +  squashfsTools,
> +
> +  # Exclude "raw" for now because dcraw is vulnerable.

Why do we then not make a list off formats to disable?

Also we should probably filter them if they are available on the platform, so that aarch64 and darwin works better.

Also I am not a huge fan of having two lists. can we combine them somehow?
