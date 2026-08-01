From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: 29.37.0 -> 30.4.0
Date: Sat, 01 Aug 2026 05:52:58 +0000
Message-ID: <547845.rc3694747522@nixpkgs.nixlore.dev>
In-Reply-To: <547845.rc3693084560@nixpkgs.nixlore.dev>
References: <547845@nixpkgs.nixlore.dev> <547845.rc3693084560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547845#discussion_r3694747522
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
> @@ -31,11 +31,6 @@ buildGoModule (finalAttrs: {
>      "static_build"
>    ];
>  
> -  postPatch = ''
> -    # these tests requires internet access
> -    rm cli/image/image_test.go config/migrate_glyphs_test.go cli/upgrade/notice_test.go segments/upgrade_test.go
> -  '';
> -

Ah, totally missed the other files, updated now. Thanks!
