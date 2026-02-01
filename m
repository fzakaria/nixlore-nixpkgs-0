From: "samemrecebi" <samemrecebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Sun, 01 Feb 2026 09:38:25 +0000
Message-ID: <482846.rc2750864121@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2748098505@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2748098505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2750864121
X-GitHub-Login: samemrecebi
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

The official build of citron has discord precence enabled, i am keeping the application the way its distributed to other platforms.
