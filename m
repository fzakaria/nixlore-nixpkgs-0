From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sessiond-uaccess: 0.1.0 -> 0.1.1
Date: Wed, 07 Oct 2026 20:03:38 +0000
Message-ID: <570689.rc4211408170@nixpkgs.nixlore.dev>
In-Reply-To: <570689.rc4211359739@nixpkgs.nixlore.dev>
References: <570689@nixpkgs.nixlore.dev> <570689.rc4211359739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570689#discussion_r4211408170
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessiond-uaccess/package.nix b/pkgs/by-name/se/sessiond-uaccess/package.nix
> @@ -1,24 +1,31 @@
> [...]
>    pname = "sessiond-uaccess";
> -  version = "0.1.0";
> -
> -  cargoHash = "sha256-fdsMnG8a6+6ZCeE16vRkpX4BtJsbngvw4QTB3CNnMIM=";
> +  version = "0.1.1";
>  
> -  src = fetchgit {
> -    url = "https://tangled.org/did:plc:dkc53ch7wt7gilra4irpdqol";

yes, my bad for not mentioning it, moved core sessiond clients to one monorepo, it's much easier to maintain it
