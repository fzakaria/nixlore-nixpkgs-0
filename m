From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Sun, 01 Feb 2026 21:25:04 +0000
Message-ID: <482846.rc2751981189@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2748098505@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2748098505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2751981189
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,218 @@
> [...]
> +  vulkan-headers,
> +  vulkan-loader,
> +  simpleini,
> +  zlib,
> +  vulkan-memory-allocator,
> +  zstd,
> +  unzip,
> +  withDiscordPresence ? true,

I won't block on this but IMO this is wrong and we should override upstream decisions if they are wrong.
