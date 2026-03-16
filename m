From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Mon, 16 Mar 2026 07:33:23 +0000
Message-ID: <470416.rc2938628712@nixpkgs.nixlore.dev>
In-Reply-To: <470416.rc2938487209@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.rc2938487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2938628712
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ++ lib.optionals (profile == "Paranoid") [
> +    llvmPackages.bintools
> +  ];
> +
> +  # pipe2() is only exposed with _GNU_SOURCE
> +  NIX_CFLAGS_COMPILE = [ "-D_GNU_SOURCE" ];
> +
> +  # NOTE: in the next release >3.11.1

thanks, removed
