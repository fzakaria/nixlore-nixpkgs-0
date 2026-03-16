From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Mon, 16 Mar 2026 06:53:07 +0000
Message-ID: <470416.rc2938487209@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2938487209
X-GitHub-Login: Prince213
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

Not sure, but 3.12.1 should be >3.11.1 and satisfy the condition?
