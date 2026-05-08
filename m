From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Fri, 08 May 2026 18:15:43 +0000
Message-ID: <518130.rc3210542948@nixpkgs.nixlore.dev>
In-Reply-To: <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev> <518130.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#discussion_r3210542948
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14975,6 +14975,13 @@
> [...]
>    };
> +  lilith-roth = {
> +    name = "Lilith Roth";
> +    email = "lilith@roth.systems";
> +    matrix = "@lily_squeaks:matrix.roth.systems";
> +    github = "lilith-roth";
> +    githubId = 96540347;
> +  };

Maintainer entry must be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
