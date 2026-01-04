From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sun, 04 Jan 2026 09:28:14 +0000
Message-ID: <471712.rc2659531866@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2659531866
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # Netgen's 'make install' is standard, so we don't usually need postInstall
> +  # unless we want to rename the binary to avoid conflicts.
> +
> +  meta = with lib; {
> +    description = "LVS tool for VLSI circuit netlists";
> +    homepage = "http://opencircuitdesign.com/netgen/";
> +    license = licenses.gpl2Only; # Tim Edwards usually uses GPL2

Netgen is available under the GNU GPLv1 or any later version: see https://github.com/RTimothyEdwards/netgen/blob/9b4185fe6231d6b3926ee0f7b06e4749c7daab72/netgen/inetcomp.c#L6 and the Copying file. Since there's no gpl1Plus entry, gpl2Plus is sufficient.
