From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add guylamar2006
Date: Fri, 03 Oct 2025 18:22:47 +0000
Message-ID: <448293.rc2402919823@nixpkgs.nixlore.dev>
In-Reply-To: <448293.patch.e75f697ae377@nixpkgs.nixlore.dev>
References: <448293@nixpkgs.nixlore.dev> <448293.patch.e75f697ae377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448293#discussion_r2402919823
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fetchit/package.nix b/pkgs/by-name/fe/fetchit/package.nix
> @@ -81,7 +81,7 @@ buildGoModule rec {
>      homepage = "https://fetchit.readthedocs.io";
>      changelog = "https://github.com/containers/fetchit/releases/tag/${src.rev}";
>      license = licenses.agpl3Plus;
> -    maintainers = [ ];
> +    maintainers = [ guylamar2006 ];

```suggestion
    maintainers = with lib.maintainers; [ guylamar2006 ];
```
to fix the eval error
