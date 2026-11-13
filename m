From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrstreamer: init at 0.0.20
Date: Fri, 13 Nov 2026 16:50:32 +0000
Message-ID: <579347.rc4566122791@nixpkgs.nixlore.dev>
In-Reply-To: <579347.patch.402b49839f34@nixpkgs.nixlore.dev>
References: <579347@nixpkgs.nixlore.dev> <579347.patch.402b49839f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579347#discussion_r4566122791
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrstreamer/package.nix b/pkgs/by-name/mr/mrstreamer/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4+qc1oDMh+eftiWiIsjBjC2HM8bowgqM86DeKC8NmAM=";
> +  };
> +
> +  # Nix owns this installation: disable the in-app updater and explain this in
> +  # Settings. Keep this patch locally because it unconditionally identifies the
> +  # build as Nix-managed, which is specific to this package rather than upstream.
> +  patches = [ ./nix-updates.patch ];

Maybe we can upstream this?
