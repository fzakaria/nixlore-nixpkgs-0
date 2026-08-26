From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kaidan: 0.14.0 -> 0.16.0
Date: Wed, 26 Aug 2026 16:42:14 +0000
Message-ID: <495112.rc3864811433@nixpkgs.nixlore.dev>
In-Reply-To: <495112.patch.cd325b49aed9@nixpkgs.nixlore.dev>
References: <495112@nixpkgs.nixlore.dev> <495112.patch.cd325b49aed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495112#discussion_r3864811433
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kaidan/default.nix b/nixos/tests/kaidan/default.nix
> @@ -71,8 +71,8 @@
>  
>        # add user account
>        def add_user_account(user: str):
> -        click_position(26, 48) # burger menu
> -        click_position(179, 144) # add account
> +        click_position(19, 52) # burger menu

TIL you can mock UI clicks like this in nixos tests 🤯
