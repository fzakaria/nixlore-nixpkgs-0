From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandexmusic: init at 5.67.0
Date: Thu, 11 Sep 2025 06:24:35 +0000
Message-ID: <441840.rc2338818286@nixpkgs.nixlore.dev>
In-Reply-To: <441840.rc2337576348@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev> <441840.rc2337576348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840#discussion_r2338818286
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17235,6 +17235,12 @@
>      githubId = 44561540;
>      name = "Synth Morxemplum";
>    };
> +  maxmosk = {
> +    email = "maximmosk4@gmail.com";
> +    github = "maxmosk";
> +    githubId = 89240935;
> +    name = "Maxim Moskalets";

also place it alphabetically:
```sh
nix-shell --run "treefmt maintainers/maintainer-list.nix"
```
