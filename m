From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Thu, 08 Oct 2026 15:07:50 +0000
Message-ID: <501860.rc4220684029@nixpkgs.nixlore.dev>
In-Reply-To: <501860.patch.94dee1b1843b@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev> <501860.patch.94dee1b1843b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#discussion_r4220684029
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/driftwm/package.nix b/pkgs/by-name/dr/driftwm/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  versionCheckHook,
> +  vulkan-loader,
> +  wayland,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "driftwm";
> +  version = "0.1.1";

its on version 0.19.0 now
