From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Sun, 02 Nov 2025 15:45:54 +0000
Message-ID: <457151.rc2484875109@nixpkgs.nixlore.dev>
In-Reply-To: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev> <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#discussion_r2484875109
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19574,6 +19574,12 @@
>      githubId = 25278;
>      name = "Otavio Salvador";
>    };
> +  otheanalyst = {
> +    name = "oTheAnalyst";
> +    email = "unfixable47@proton.me";
> +    github = "oTheAnalyst";
> +    githubId = "30744769";

must be a number, not a string
```suggestion
    githubId = 30744769;
```
please, pay attention to the CI fails, we're not gonna do it for you forever
