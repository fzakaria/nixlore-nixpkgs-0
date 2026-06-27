From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: add update script passthru attribute
Date: Sat, 27 Jun 2026 23:59:22 +0000
Message-ID: <531653.rc3487028400@nixpkgs.nixlore.dev>
In-Reply-To: <531653.patch.f77ba8a01a98@nixpkgs.nixlore.dev>
References: <531653@nixpkgs.nixlore.dev> <531653.patch.f77ba8a01a98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531653#discussion_r3487028400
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

AFAIK this would not work

```suggestion
  passthru.updateScript = nix-update-script { };
```
