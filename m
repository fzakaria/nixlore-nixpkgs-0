From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:42:33 +0000
Message-ID: <477797.rc2675875103@nixpkgs.nixlore.dev>
In-Reply-To: <477797.rc2675771863@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.rc2675771863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675875103
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +          libX11
> +        ]
> +      }:$out/lib/netgen/tcl"
> +  '';
> +
> +  meta = {
> +    description = "LVS tool for VLSI circuit netlists";
> +    homepage = "http://opencircuitdesign.com/netgen/";

Works for me.
