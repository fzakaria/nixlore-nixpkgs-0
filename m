From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Thu, 10 Dec 2026 18:51:17 +0000
Message-ID: <596440.rc4877474283@nixpkgs.nixlore.dev>
In-Reply-To: <596440.rc4877404502@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.rc4877404502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4877474283
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    simpleini
> +    sirit
> +    spirv-headers
> +    tzdb_to_nx
> +    vulkan-headers
> +    vulkan-memory-allocator
> +    vulkan-utility-libraries
> +    xbyak

`isx86` probably preferable just in case anyone wants to build this on an older unsupported platform
