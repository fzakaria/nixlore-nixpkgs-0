From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-duckdb: init at 1.9.6
Date: Fri, 31 Oct 2025 04:45:39 +0000
Message-ID: <457151.rc2480151830@nixpkgs.nixlore.dev>
In-Reply-To: <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
References: <457151@nixpkgs.nixlore.dev> <457151.patch.58e658451af4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457151#discussion_r2480151830
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -19580,6 +19580,12 @@
>      github = "OlivierNicole";
>      githubId = 14031333;
>    };
> +  otheanalyst ={

this is what was asking for a Nixfmt treatment (or, better, Treefmt: run `nix-shell --run "treefmt maintainers"`)
