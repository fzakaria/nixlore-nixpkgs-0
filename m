From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 04:51:29 +0000
Message-ID: <434862.rc2284052558@nixpkgs.nixlore.dev>
In-Reply-To: <434862.patch.9feb861ccd76@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.patch.9feb861ccd76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2284052558
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27707,6 +27707,12 @@
> [...]
>      name = "Xavier Zwirtz";
>    };
> +  xavwe = {
> +    email = "git@xavwe.dev";
> +    github = "xavwe";
> +    githubId = 125409009;
> +    name = "Xaver Wenhart";
> +  };

maintainer addition should be a **separate** commit (within **this** PR! don't open a new one), that **precedes** new content
