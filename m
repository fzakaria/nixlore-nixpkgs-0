From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus-lts: 7.0.1 -> 7.0.2
Date: Mon, 19 Oct 2026 11:58:32 +0000
Message-ID: <574882.rc4313525334@nixpkgs.nixlore.dev>
In-Reply-To: <574882.patch.05a6d941b7fe@nixpkgs.nixlore.dev>
References: <574882@nixpkgs.nixlore.dev> <574882.patch.05a6d941b7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574882#discussion_r4313525334
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/package.nix b/pkgs/by-name/in/incus/package.nix
> @@ -2,7 +2,7 @@ import ./generic.nix {
>    hash = "sha256-Kqz1fF/0jvqOtYqYSPI37M5vmqNrpfdZx2isbLcJTJg=";
>    version = "7.5.1";
>    vendorHash = "sha256-erg2ull2Dvw4lXIcjDyS/HVObqYUIh7k4GUsTJ61giY=";
> -  patches = fetchpatch2: [ ];
> +  patches = fetchpatch: [ ];

same here ?
