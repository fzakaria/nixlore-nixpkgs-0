From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-today: init at 0.1.7
Date: Tue, 16 Jun 2026 18:21:38 +0000
Message-ID: <532229.rc3423050338@nixpkgs.nixlore.dev>
In-Reply-To: <532229.patch.e881e1be92ed@nixpkgs.nixlore.dev>
References: <532229@nixpkgs.nixlore.dev> <532229.patch.e881e1be92ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532229#discussion_r3423050338
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3614,6 +3614,12 @@
> [...]
>      githubId = 45184892;
>    };
> +  bitSheriff = {
> +    email = "root@bitsheriff.dev";
> +    github = "bitSheriff";
> +    githubId = 44727821;
> +    name = "bitSheriff";
> +  };

should be in a separate commit called `maintainers: add bitSheriff`
