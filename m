From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/crowdsec: init module
Date: Wed, 27 Aug 2025 15:02:43 +0000
Message-ID: <437310.rc2304251890@nixpkgs.nixlore.dev>
In-Reply-To: <437310.patch.de66c73a1938@nixpkgs.nixlore.dev>
References: <437310@nixpkgs.nixlore.dev> <437310.patch.de66c73a1938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437310#discussion_r2304251890
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2,18 +2,18 @@
> [...]
> +   github = "GithubUsername";
> +   githubId = your-github-id;
>  
> -     keys = [{
> +   keys = [{
>         fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
> -     }];
> +   }];

Unrelated whitespace changes: please revert this to the previous indentation.

Maybe you have a "format on save" tool that is misbehaving?

Note this is part of your [maintainers: add m0ustach3](https://github.com/NixOS/nixpkgs/pull/437310/commits/403154ff68d67fee3b18088a9813a0aaa33a89ea) commit, so _that_ commit should be amended to remove the unrelated changes. If you're not careful, you could end up adding the changes in one commit, and reverting them in the next 😁
