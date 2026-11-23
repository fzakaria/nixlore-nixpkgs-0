From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Mon, 23 Nov 2026 15:45:55 +0000
Message-ID: <573155.rc4668137719@nixpkgs.nixlore.dev>
In-Reply-To: <573155.rc4632944339@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev> <573155.rc4632944339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#discussion_r4668137719
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -400,6 +505,8 @@ in
>    # cond-expand has no chicken-5 clause any more
>    slib-wt-tree = broken;
>    srfi-137 = broken;
> +  # modules are installed with incorrect filenames for some reason, making them unimportable
> +  srfi-227 = broken;

OK srfi-227 turns out to be broken on salmonella, too. Updated accordingly.
