From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 14:26:26 +0000
Message-ID: <426309.rc2216179041@nixpkgs.nixlore.dev>
In-Reply-To: <426309.rc2215266490@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.rc2215266490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216179041
X-GitHub-Login: llakala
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

I think clarifying intentions is important. There are really two things I think should be communicated to contributors:

A. Some of these don't apply to every PR, like adding release notes
B. If you don't understand how to do some of these, it's okay - but doing as many as possible will help for a quick merge

I think A is hard to express well in a toplevel comment, and can be better expressed in something like #425516 - which is why I'm not touching the first half of the sentence. However, I think the new wording doesn't communicate B at all, which is a mistake in my eyes. Phrasing is important to make nixpkgs more welcome to new contributors.

Here's an alternate wording that helps to clarify B more:
```md
<!-- Please check what applies. Doing more of these helps your PR to be merged quickly! -->
```
I don't need mine to be the wording that wins out! I just feel that we need to communicate "do what you can", and as it stands, this PR makes the template feel more inaccessible.
