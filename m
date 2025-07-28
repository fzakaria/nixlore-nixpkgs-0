From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 17:56:23 +0000
Message-ID: <429114.rc2237461757@nixpkgs.nixlore.dev>
In-Reply-To: <429114.patch.bcf99f206955@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.patch.bcf99f206955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2237461757
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      genericName = finalAttrs.meta.description;
> +      categories = [ "Game" ];
> +    })
> +  ];
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~marcin-serwin/anarch-re";
> +    description = "A fork of a suckless FPS";

Description should not start with an article, see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes. 
```suggestion
    description = "Fork of a suckless FPS";
```
