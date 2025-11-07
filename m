From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:35:07 +0000
Message-ID: <459543.rc2505173369@nixpkgs.nixlore.dev>
In-Reply-To: <459543.patch.e0d3dd020b50@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.patch.e0d3dd020b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505173369
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/package-types.nix b/lib/package-types.nix
> @@ -0,0 +1,12 @@
> [...]
> +  "library"
> +  "container"
> +  "operating-system"
> +  "device-driver"
> +  "firmware"
> +  "file"
> +  "data"
> +] lib.id

Is there a source of truth to this list?

What will break when someone well-meaning adds `bytecode`, `virtual-machine` or `webapp` to this list?
