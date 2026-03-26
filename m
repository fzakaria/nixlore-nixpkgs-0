From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: init at 0-unstable-2026-03-30
Date: Thu, 26 Mar 2026 21:51:58 +0000
Message-ID: <502716.rc2997858212@nixpkgs.nixlore.dev>
In-Reply-To: <502716.rc2982012571@nixpkgs.nixlore.dev>
References: <502716@nixpkgs.nixlore.dev> <502716.rc2982012571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502716#discussion_r2997858212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scl-management/package.nix b/pkgs/by-name/sc/scl-management/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Minimal IaaS system with strong tenant separation and small TCB";
> +    longDescription = "The Separation Control Layer is a minimal IaaS system built in Rust with strong tenant separation and small TCB. It is intended for providing an easy-to-use API to manage a VM-based separation layer underlying to user-facing infrastructure such as tenant-specific Kubernetes clusters.";

Actually, yes.
