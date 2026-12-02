From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: allow fetchTags without leaveDotGit
Date: Wed, 02 Dec 2026 16:02:23 +0000
Message-ID: <596608.c7351345462@nixpkgs.nixlore.dev>
In-Reply-To: <596608@nixpkgs.nixlore.dev>
References: <596608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596608#issuecomment-7351345462
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for helping out!
> 
> I previously made a PR #589603 to fix the use case of deep-clonimg without .git, broken by my `postCheckout` PR.
> 
> * PR [fetchgit: fix deep cloning from tag reference when not leaving `.git` #589603](https://github.com/NixOS/nixpkgs/pull/589603)
> 
> Are we addressing the same thing?

I don't think so, but thank you for the prompt to look at your PR properly! I think yours is dealing with `deepClone`, whereas this is only interested in `fetchTags` and doesn't require anything other than removing a now-incorrect eval-time assertion.
