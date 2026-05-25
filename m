From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wild-unwrapped: 0.8.0 -> 0.9.0
Date: Mon, 25 May 2026 15:23:48 +0000
Message-ID: <523514.rc3298912922@nixpkgs.nixlore.dev>
In-Reply-To: <523514.patch.f02afd724b76@nixpkgs.nixlore.dev>
References: <523514@nixpkgs.nixlore.dev> <523514.patch.f02afd724b76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523514#discussion_r3298912922
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild-unwrapped/package.nix b/pkgs/by-name/wi/wild-unwrapped/package.nix
> @@ -10,20 +10,24 @@
> [...]
> +  cargoHash = "sha256-ADJLtTRXcVWcbvgwXvCs0wxcGp2XP1LZJUJ4hpuzVHQ=";
> +
> +  cargoBuildFlags = [
> +    "-p"
> +    "wild-linker"
> +  ];
>  
> -  strictDeps = true;

~~why remove strictDeps?~~

> I also removed strictDeps as it is redundant (buildRustPackage already unconditionally enables this).

ah
