From: "name-tar-xz" <name-tar-xz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Fri, 20 Feb 2026 17:51:42 +0000
Message-ID: <483360.rc2834414221@nixpkgs.nixlore.dev>
In-Reply-To: <483360.rc2814313136@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.rc2814313136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2834414221
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -7,4 +7,5 @@ lib.mapAttrs (name: scheduler: callPackage scheduler { }) {
>    cscheds = import ./scx_cscheds.nix;
>    rustscheds = import ./scx_rustscheds.nix;
>    full = import ./scx_full.nix;
> +  loader = import ./scx_loader.nix;

Sorted alphabetically, though I'm not sure if it makes sense considering each package's different uses.
