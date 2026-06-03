From: "p0ryae" <p0ryae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-vpn-client: init at version 3.0.0 & NixOS module
Date: Wed, 03 Jun 2026 06:35:19 +0000
Message-ID: <511518.rc3346406415@nixpkgs.nixlore.dev>
In-Reply-To: <511518.rc3326140859@nixpkgs.nixlore.dev>
References: <511518@nixpkgs.nixlore.dev> <511518.rc3326140859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511518#discussion_r3346406415
X-GitHub-Login: p0ryae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix b/pkgs/by-name/az/azure-vpn-client-unwrapped/package.nix
> @@ -0,0 +1,219 @@
> [...]
> +  pkg-config,
> +  runCommand,
> +  stdenv,
> +  stdenvNoCC,
> +  systemdLibs,
> +  xdg-utils,
> +  zenity,
> +  # keep-sorted end

Oh thanks for the suggestion! Worked well. I've only had one issue where the file picker wouldn't pop up for profile import, but your changes (as you mentioned) seemed to have fixed it. Great work on this btw!
