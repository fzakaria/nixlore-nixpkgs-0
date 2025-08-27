From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 18:15:05 +0000
Message-ID: <437434.rc2304941271@nixpkgs.nixlore.dev>
In-Reply-To: <437434.rc2304869850@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.rc2304869850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2304941271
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

This may be a stupid question, but since we have zh.fail, couldn't we automate issue creation for failing build? Theses issues could ping the package maintainers like r-ryantm bot prs, right? It would create a lot of issues, but imo that would avoid some maintainer not seeing their package failing for quite a while, and i've personally miss some package i maintain as i am not actively rebuilding them since they are cached on my config
