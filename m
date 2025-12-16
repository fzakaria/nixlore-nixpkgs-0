From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Tue, 16 Dec 2025 01:35:57 +0000
Message-ID: <428206.rc2621402581@nixpkgs.nixlore.dev>
In-Reply-To: <428206.rc2621277083@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.rc2621277083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2621402581
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix
> @@ -0,0 +1,231 @@
> [...]
> +    description = "Node-based, non-destructive, procedural 2D vector & raster editor";
> +    homepage = "https://github.com/GraphiteEditor/Graphite";
> +
> +    # All of Graphite's code is licensed under Apache-2.0 license.
> +    #
> +    # However, this derivation also bundles the official branding which is owned by the Graphite project.
> +    # NixOS is permitted to redistribute full Graphite sources and binaries, including the official branding.
> +    license = lib.licenses.unfreeRedistributable;

I am just concerned if though NixOS has permission to redistribute it doesn't mean the user would. This also links directly to the license so the user can view in case, they are thinking of redistributing the ide.
