From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: add update script passthru attribute
Date: Sun, 28 Jun 2026 00:04:11 +0000
Message-ID: <531653.rc3487034636@nixpkgs.nixlore.dev>
In-Reply-To: <531653.rc3487028400@nixpkgs.nixlore.dev>
References: <531653@nixpkgs.nixlore.dev> <531653.rc3487028400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531653#discussion_r3487034636
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
> @@ -39,6 +46,8 @@ buildDotnetModule (finalAttrs: {
>      SDL2_image
>    ];
>  
> +  passthru.updateScript.command = nix-update-script { };

> i looked it up, it seems i am wrong

Oh, I just searched other dotnet packages using the update script to compare, and they [don't include `.command`](https://github.com/NixOS/nixpkgs/blob/5ed5db5124fddc76fd46f73344afdc7231c5081f/pkgs/by-name/wh/wheelwizard/package.nix#L75), so now I don't know what to believe :see_no_evil:
