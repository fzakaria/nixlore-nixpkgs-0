From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] plakar-plugin-gcs: init at 1.1.0
Date: Tue, 21 Jul 2026 18:59:57 +0000
Message-ID: <544227.rc3624937099@nixpkgs.nixlore.dev>
In-Reply-To: <544227.patch.a72f9e152e60@nixpkgs.nixlore.dev>
References: <544227@nixpkgs.nixlore.dev> <544227.patch.a72f9e152e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544227#discussion_r3624937099
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar-plugin-proxmox/package.nix b/pkgs/by-name/pl/plakar-plugin-proxmox/package.nix
> @@ -0,0 +1,73 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +let
> +  name = "proxmox";

Let's stick with the usual way and hardcode `proxmox` everywhere.
