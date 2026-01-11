From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sun, 11 Jan 2026 17:50:25 +0000
Message-ID: <474068.rc2679975594@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.60f96eb34459@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.60f96eb34459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2679975594
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7514,6 +7514,12 @@
>      githubId = 20847625;
>      name = "Elizabeth Paź";
>    };
> +  ehrenschwan-gh = {
> +    email = "luca@ehrenschwan.dev";
> +    github = "ehrenschwan";

This should be your full GitHub username as seen in the path of your profile URL (`https://github.com/ehrenschwan-gh`).


```suggestion
    github = "ehrenschwan-gh";
```
