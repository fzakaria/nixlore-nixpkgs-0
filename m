From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 21:59:07 +0000
Message-ID: <480395.rc2702757222@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.4787f35ede84@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.4787f35ede84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702757222
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -68,14 +76,17 @@ runs:
> [...]
> +            },
> +            {
> +              sha: pin_bump_sha
>              }
>            ].filter(({ sha }) => Boolean(sha))
>  
> -          console.log('Checking out the following commits:', commits)
> +          console.log('Fetching out the following commits:', commits)

Whoops, I had a typo here:
```suggestion
          console.log('Fetching the following commits:', commits)
```
