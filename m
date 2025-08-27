From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README.md: clarify maintainer removal
Date: Wed, 27 Aug 2025 17:49:17 +0000
Message-ID: <437434.rc2304869850@nixpkgs.nixlore.dev>
In-Reply-To: <437434.patch.77ffc77f539a@nixpkgs.nixlore.dev>
References: <437434@nixpkgs.nixlore.dev> <437434.patch.77ffc77f539a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437434#discussion_r2304869850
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

maybe adding `over [period]`? It does have "We would typically look at it if we notice that the author hasn't reacted to package-related notifications for more than 3 months." ... but many package don't have update-script (or people doing the update pr) making it difficult to spot inactive maintainer based on that metric alone
