From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:09:11 +0000
Message-ID: <437434.rc2304925731@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304869850@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304869850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2304925731
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -36,13 +36,13 @@ If you're adding yourself as a maintainer as part of another PR (in which you be
>  
>  ### How to lose maintainer status
>  
> -Maintainers who have become inactive on a given package can be removed.
> +Maintainers who have become inactive can be removed.

I think that's the only metric that really counts, though. For example take #261671. Maintainer `tomkoid` added their maintainer handle and a single package. Their last activity was in December 2023, in #272945, where they updated the package to 1.0. This is still the latest upstream version (well, it's their own package).

Activity-wise, they have been very inactive. But from a perspective of maintaining their package - no problem. The package is on the latest version and it still builds fine. So I don't think we have grounds for removal based on inactivity.

Thus, I think the 3 months inactivity period should indeed be tied to "there was something to do, but you didn't do your job as a maintainer". Because we don't have a good story of telling people about "your build now fails", we're left with only "you were requested for review, but you didn't act on it".
