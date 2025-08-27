From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: require GitHub handle (documentation)
Date: Wed, 27 Aug 2025 13:34:21 +0000
Message-ID: <437469.rc2303954125@nixpkgs.nixlore.dev>
In-Reply-To: <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
References: <437469@nixpkgs.nixlore.dev> <437469.patch.c09d16c0a1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437469#discussion_r2303954125
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -139,7 +138,7 @@ When adding users to [`maintainer-list.nix`](./maintainer-list.nix), the followi
>  
>    First, make sure that the listed GitHub handle matches the author of the commit.
>  
> -  Then, visit the URL `https://api.github.com/users/ghost` and validate that the `id` field matches the provided `githubId`.
> +  Then, visit the URL `https://api.github.com/user/10137` and validate that the `login` field matches the provided `github` handle.

10_000%+ for this change, that is the api endpoint I've been using the past years. I had forgotten that this url was not documented/recommended.
