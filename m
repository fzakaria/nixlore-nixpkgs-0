From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 20:28:46 +0000
Message-ID: <425831.rc2214229708@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2210946922@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2210946922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2214229708
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> -
> ----
> -
> -Add a :+1: [reaction] to [pull requests you find important].
> -
> -[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
> -[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> +- Tested:

> I'm open for removal of other items, but feel they are out of scope for this PR, because they will introduce a lot more discussion.

Sounds good.

> I left the "if applicable" part out, because the comment above already says that some points don't apply.

I feel that the "is applicable" wording is still important, because it's unclear which checboxes the toplevel comment applies to. For example, which ones applies to more PRs? 

1. Checking that the package builds
2. Adding release notes

It's fairly obvious, but this isn't actually *stated*. Wording can help here.  I would phrase it as:
```diff
- - Tested:
+ - Tested (only applies to PRs where tests exist):
```
Or something similar.
