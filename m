From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aliases: cleanups and keep-sorted
Date: Sun, 26 Oct 2025 16:36:38 +0000
Message-ID: <455735.r3381212476@nixpkgs.nixlore.dev>
In-Reply-To: <455735@nixpkgs.nixlore.dev>
References: <455735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455735#pullrequestreview-3381212476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good stuff, thank you!

I went through the commits, adjusted the commit messages a bit and move some more "preserve" aliases to the top in the second commit. I also dropped the commit that changed `''` to `"` for multi-line messages, because I believe this changes the messages contents.

With the split, I was able to recreate the last commit easily, nice.

(I also adjusted the commit hash in .git-blame-ignore-revs after my rebase)

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
