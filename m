From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obj2voxel: init at 1.3.4
Date: Thu, 05 Oct 2023 19:10:58 +0000
Message-ID: <254299.rc1347861798@nixpkgs.nixlore.dev>
In-Reply-To: <254299.rc1323162658@nixpkgs.nixlore.dev>
References: <254299@nixpkgs.nixlore.dev> <254299.rc1323162658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254299#discussion_r1347861798
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6339,6 +6339,10 @@
>      githubId = 1447245;
>      name = "Robin Gloster";
>    };
> +  gm6k = {
> +    email = "nix@quidecco.pl";
> +    name = "Isidor Zeuner";
> +  };

Still not required: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L7
"Optional, but at least one of email, matrix _or_ githubId must be given"

Let's focus on issues relevant to this PR...
