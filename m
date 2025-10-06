From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nail-parquet: init at 1.6.5
Date: Mon, 06 Oct 2025 13:18:19 +0000
Message-ID: <449066.rc2406249118@nixpkgs.nixlore.dev>
In-Reply-To: <449066.patch.1123470fa838@nixpkgs.nixlore.dev>
References: <449066@nixpkgs.nixlore.dev> <449066.patch.1123470fa838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449066#discussion_r2406249118
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -17999,6 +17999,12 @@
> [...]
>      name = "Nathan Regner";
>    };
> +  nathanscully = {
> +    email = "nath@nscully.com";
> +    github = "nathanscully";
> +    githubId = 3359816;
> +    name = "Nathan Scully";
> +  };

maintainer addition must be done in a separate commit (within this PR! don't make a new one), that _precedes_ newly added content
