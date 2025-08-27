From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:46:18 +0000
Message-ID: <437434.rc2305019162@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304869850@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304869850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2305019162
X-GitHub-Login: Sigmanificient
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

`label:"0.kind: build failure"` has already ~500 issues on it. I like the idea of having a platform dedicated to receive notification, but that would be one more step to do, so most maintainers will probably not bother with it. We may even have double notification on github/[that-other-platform]

We would also open issue only for the package that is failing, not all dependant, so it wouldn't be 8k issues created, but way less. And they would combines platforms too
