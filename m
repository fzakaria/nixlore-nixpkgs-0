From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Sat, 08 Nov 2025 07:42:02 +0000
Message-ID: <459543.rc2506354284@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505173369@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505173369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2506354284
X-GitHub-Login: fgaz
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

> The idea is to provide a general set of metadata that isn't tailored to a particular SBOM format that provides extensive information of what the package actually is.

Sounds like RFC146!
