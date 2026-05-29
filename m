From: "p0ryae" <p0ryae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-vpn-client: init at version 3.0.0 & NixOS module
Date: Fri, 29 May 2026 18:12:27 +0000
Message-ID: <511518.rc3326140859@nixpkgs.nixlore.dev>
In-Reply-To: <511518.patch.464c43b291f1@nixpkgs.nixlore.dev>
References: <511518@nixpkgs.nixlore.dev> <511518.patch.464c43b291f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511518#discussion_r3326140859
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

You might want to add `...` at the end of here. nix was throwing me an error about it.
