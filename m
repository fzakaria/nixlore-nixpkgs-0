From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/git: adopt
Date: Sat, 03 Jan 2026 20:52:52 +0000
Message-ID: <476697.rc2659145012@nixpkgs.nixlore.dev>
In-Reply-To: <476697.patch.d271094e8863@nixpkgs.nixlore.dev>
References: <476697@nixpkgs.nixlore.dev> <476697.patch.d271094e8863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476697#discussion_r2659145012
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18067,6 +18067,11 @@
>      githubId = 96225281;
>      name = "Mustafa Çalışkan";
>    };
> +  mushrowan = {
> +    email = "roarch@proton.me";
> +    github = "mushrowan";
> +    githubId = 69822445;

Hi, and welcome!

It seems that the name field is mandatory. (Obviously feel free to edit as desired :) )

```suggestion
    githubId = 69822445;
    name = "Rowan";
```
