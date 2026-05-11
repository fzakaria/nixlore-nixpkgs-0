From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dealers-choice: init at 0.0.15
Date: Mon, 11 May 2026 03:29:45 +0000
Message-ID: <509887.rc3216206837@nixpkgs.nixlore.dev>
In-Reply-To: <509887.patch.3ffd81949163@nixpkgs.nixlore.dev>
References: <509887@nixpkgs.nixlore.dev> <509887.patch.3ffd81949163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509887#discussion_r3216206837
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dealers-choice/package.nix b/pkgs/by-name/de/dealers-choice/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Online Multiplayer Stud and Draw Poker, Texas Hold'em and Omaha";
> +    homepage = "https://dealer-s-choice.github.io/";
> +    changelog = "https://github.com/Dealer-s-Choice/${finalAttrs.pname}/blob/v${finalAttrs.version}/ChangeLog";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

New packages without maintainers are not accepted. Please follow the instructions in maintainers/README.md to add yourself.
