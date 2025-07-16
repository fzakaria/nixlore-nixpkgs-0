From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 16:57:20 +0000
Message-ID: <425831.rc2210977837@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2210934232@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2210934232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210977837
X-GitHub-Login: wolfgangwalther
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

> which ones ARE hard requirements

This information was not present in the longer version either.

> but "merely serve as information for reviewers" was an important piece of info.

No, it's **wrong** info, because it indicates, that "checking all boxes is not required, it's only nice for the reviewer to have". But that's not what this message should convey. The idea of this list is that *some points just don't apply*. But **all points that do, should also be checked**.

Aka, there should not be an "optionally being nice towards reviewers". Those points either apply or they don't.
