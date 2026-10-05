From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-wrapper: use correct shell when cross-compiling
Date: Mon, 05 Oct 2026 11:59:08 +0000
Message-ID: <570466.r5414157452@nixpkgs.nixlore.dev>
In-Reply-To: <570466@nixpkgs.nixlore.dev>
References: <570466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570466#pullrequestreview-5414157452
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The Emacs part looks good.  It is great to see cross compilation fixes for Emacs.  Thanks!

---

> Stacked on https://github.com/NixOS/nixpkgs/pull/570455

I do not think it is necessary to stack this PR on that PR.  These two PRs fix two different issues of a wrapped Emacs: this PR fixes shell of the wrapper and that PR fixes cross compilation of packages, such as tree-sitter.  There is no dependency between these two PRs.  Separating them would speed up their merges.

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
