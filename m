From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 19:47:59 +0000
Message-ID: <425831.rc2211404503@nixpkgs.nixlore.dev>
In-Reply-To: <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2211404503
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> 
>  ## Things done
> 
> -
> +

I wonder if we can concisely convey the idea of "you can modify this checklist to better fit your PR, but the default checklist is designed to provide relevant information to reviewers, so make changes with care".

IIUC, no part of the template is compulsory, and some PRs will not really benefit from any of the checklist. We probably don't want to say that without _very_ careful wording, else we may encourage contributors to lazily ignore the checklist, even in the more typical scenario where it _is_ useful and relevant.
