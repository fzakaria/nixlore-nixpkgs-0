From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: add update script passthru attribute
Date: Sun, 28 Jun 2026 00:02:30 +0000
Message-ID: <531653.rc3487032760@nixpkgs.nixlore.dev>
In-Reply-To: <531653.rc3487028400@nixpkgs.nixlore.dev>
References: <531653@nixpkgs.nixlore.dev> <531653.rc3487028400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531653#discussion_r3487032760
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -39,6 +46,8 @@ buildDotnetModule (finalAttrs: {
>      SDL2_image
>    ];
>  
> +  passthru.updateScript.command = nix-update-script { };

i looked it up, [it seems i am wrong](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates)
