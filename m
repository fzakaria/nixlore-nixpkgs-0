From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sat, 08 Aug 2026 12:16:33 +0000
Message-ID: <550395.rc3740648238@nixpkgs.nixlore.dev>
In-Reply-To: <550395.rc3740414335@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev> <550395.rc3740414335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#discussion_r3740648238
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
> @@ -99,5 +83,5 @@ in
>      ]
>    );
>  
> -  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
> +  meta.maintainers = with lib.maintainers; [ yiyu ];

Thanks, but I don't think it should.  Essentially, I renamed the old `river-classic` module file from `river.nix` to `river-classic.nix` along with some changes.  Then, I added a new file `river.nix` which is the module for river `0.4.x`.  The diff came out noisy because it doesn't show the file renaming part, instead, the diff shows changes that I made to the `river.nix` file.
