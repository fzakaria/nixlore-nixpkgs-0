From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 14:43:41 +0000
Message-ID: <426309.rc2216235060@nixpkgs.nixlore.dev>
In-Reply-To: <426309.rc2215266490@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.rc2215266490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216235060
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,21 +1,18 @@
> 
>  ## Things done
> 
> -
> +

I tried to write up various answers to this.. but somehow I always end up at https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213773561. Before we can reasonably change these comments, we should do the split. Because different things apply to the different sections, imho.

> I just feel that we need to communicate "do what you can"

I'm not opposing that, but I don't think the current template communicates that at all either. You are bringing up valid points for this comments in what it *should* do - but I don't think the comment previously *did* them.

My key here is the removal of false information: `but merely serve as information for reviewers` is just bad advice. These points are very important for the author, too - and *not* just for the reviewer.
