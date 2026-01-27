From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kryoptic: 1.3.1 -> 1.4.0
Date: Tue, 27 Jan 2026 05:53:29 +0000
Message-ID: <470581.rc2730378657@nixpkgs.nixlore.dev>
In-Reply-To: <470581.patch.326c2c76b8db@nixpkgs.nixlore.dev>
References: <470581@nixpkgs.nixlore.dev> <470581.patch.326c2c76b8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470581#discussion_r2730378657
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryoptic/package.nix b/pkgs/by-name/kr/kryoptic/package.nix
> @@ -8,35 +10,32 @@
>    openssl,
>    pkg-config,
>    sqlite,
> -  fips ? false,

Why delete the FIPS stuff? It seems like FIPS support is still optional in the package.
https://github.com/latchset/kryoptic/blob/22d6c221acb0075e6e2d3baf2efb2ba11904f141/Cargo.toml#L114
