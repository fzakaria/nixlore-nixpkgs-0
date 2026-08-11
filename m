From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:25:45 +0000
Message-ID: <545183.rc3757502579@nixpkgs.nixlore.dev>
In-Reply-To: <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757502579
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tests = { inherit (nixosTests) pumpkin-mc; };
> +  };
> +
> +  meta = {
> +    description = "Minecraft server built entirely in Rust, focused on performance, compatibility and configurability";
> +    homepage = "https://pumpkinmc.org/";
> +    changelog = "https://github.com/Pumpkin-MC/Pumpkin/commits/master/";
> +    license = lib.licenses.gpl3Only;

It's not confirmed that it's gpl3Only, the Cargo.toml only uses the generic SPDX ID of GPL-3.0 rather than GPL-3.0-only or GPL-3.0-or-later
