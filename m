From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Mon, 16 Feb 2026 23:02:47 +0000
Message-ID: <483360.rc2814313136@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.4e61bbd7ff8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2814313136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -7,4 +7,5 @@ lib.mapAttrs (name: scheduler: callPackage scheduler { }) {
>    cscheds = import ./scx_cscheds.nix;
>    rustscheds = import ./scx_rustscheds.nix;
>    full = import ./scx_full.nix;
> +  loader = import ./scx_loader.nix;

Please keep this sorted
