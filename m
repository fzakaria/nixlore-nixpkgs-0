From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nopass: init at 0.2.1
Date: Sat, 08 Aug 2026 15:59:58 +0000
Message-ID: <550299.rc3741023232@nixpkgs.nixlore.dev>
In-Reply-To: <550299.patch.7fce808bdc94@nixpkgs.nixlore.dev>
References: <550299@nixpkgs.nixlore.dev> <550299.patch.7fce808bdc94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550299#discussion_r3741023232
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nopass/package.nix b/pkgs/by-name/no/nopass/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pkg-config,
> +  udev,
> +  # The FIDO2 security-key slot pulls in a C HID stack. Off by default,
> +  # exactly as in Cargo.toml.
> +  withSecurityKey ? false,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

rec pattern is outdated, finalAttrs is preferred
