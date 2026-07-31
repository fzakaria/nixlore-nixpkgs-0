From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liteparse: 1.5.3 -> 2.8.0
Date: Fri, 31 Jul 2026 07:48:28 +0000
Message-ID: <545013.rc3688890286@nixpkgs.nixlore.dev>
In-Reply-To: <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
References: <545013@nixpkgs.nixlore.dev> <545013.patch.be5fab7fd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545013#discussion_r3688890286
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
> @@ -1,50 +1,155 @@
> [...]
> +  cargoInstallFlags = [
> +    "--path"
> +    "crates/liteparse"
> +  ];
> +  doCheck = false;
>  
> -  nativeBuildInputs = [ makeBinaryWrapper ];
> +  postPatch = ''

Please, move right below `src`.
