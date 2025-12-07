From: "danberdev" <danberdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Sun, 07 Dec 2025 23:56:47 +0000
Message-ID: <468537.rc2596719388@nixpkgs.nixlore.dev>
In-Reply-To: <468537.rc2596204840@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.rc2596204840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2596719388
X-GitHub-Login: danberdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  fetchurl,
> +  patchPpdFilesHook,
> +  patchelfUnstable,
> +}:
> +
> +let
> +  version = "1.00.39.12_00.15";
> +  installationPath = if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64" else "i386";

 I've tried to cross-compile, also got errors, and I could not manage to fix them yet. I'll definitely look into this later, at the moment I have limited the platforms to those that should work (x86-64 tested).
