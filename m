From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-post-build-hook-queue: init at 1.1.0
Date: Mon, 16 Feb 2026 06:00:28 +0000
Message-ID: <490792.rc2810800701@nixpkgs.nixlore.dev>
In-Reply-To: <490792.rc2810758353@nixpkgs.nixlore.dev>
References: <490792@nixpkgs.nixlore.dev> <490792.rc2810758353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490792#discussion_r2810800701
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nix-post-build-hook-queue.nix b/nixos/modules/services/development/nix-post-build-hook-queue.nix
> @@ -0,0 +1,196 @@
> [...]
> +        Group = cfg.group;
> +
> +        StandardInput = "socket";
> +
> +        RuntimeDirectory = "nix-post-build-hook-queue";
> +
> +        # hardening
> +        DevicePolicy = "closed";

The test fails with `DevicePolicy = "strict";`
