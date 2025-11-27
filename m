From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.htpy: init 25.12.0
Date: Thu, 27 Nov 2025 19:17:48 +0000
Message-ID: <465708.rc2569817407@nixpkgs.nixlore.dev>
In-Reply-To: <465708.patch.014ecc9d16bb@nixpkgs.nixlore.dev>
References: <465708@nixpkgs.nixlore.dev> <465708.patch.014ecc9d16bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465708#discussion_r2569817407
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7131,6 +7131,12 @@
> [...]
>      ];
>    };
> +  dunderrrrrr = {
> +    email = "emil.bjorkroth@gmail.com";
> +    github = "dunderrrrrr";
> +    githubId = 25280555;
> +    name = "Emil Björkroth";
> +  };

Maintainer entry should be added in a separate commit (within this PR! don't open a new one) that _precedes_ newly added content
