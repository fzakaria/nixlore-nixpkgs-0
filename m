From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ratpoison: 1.4.9 -> 1.4.10-beta
Date: Tue, 07 Jul 2026 09:14:48 +0000
Message-ID: <517628.rc3535095556@nixpkgs.nixlore.dev>
In-Reply-To: <517628.rc3535093561@nixpkgs.nixlore.dev>
References: <517628@nixpkgs.nixlore.dev> <517628.rc3535093561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628#discussion_r3535095556
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6087,8 +6087,13 @@
> [...]
> +  danrobi11 = {
> +    name = "dan robi";
> +    email = "danielrobidoux49@yahoo.ca";
> +    github = "danrobi11";
> +    githubId = 48020114;
> +  };
>    dariof4 = {
> -    name = "dariof4";

Also, you need to squash your commits, otherwise CI does not pass.
