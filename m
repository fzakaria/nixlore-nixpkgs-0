From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Tue, 30 Dec 2025 19:10:18 +0000
Message-ID: <475237.rc2653673250@nixpkgs.nixlore.dev>
In-Reply-To: <475237.rc2652477868@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev> <475237.rc2652477868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#discussion_r2653673250
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/redox-os/relibc/default.nix b/pkgs/os-specific/redox-os/relibc/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  RUSTC_BOOTSTRAP = 1;
> +  TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
> +
> +  # error: Usage of `RUSTC_WORKSPACE_WRAPPER` requires `-Z unstable-options`
> +  auditable = false;
> +
> +  doCheck = false;
> +  patchPhase = ''

Fixed.
