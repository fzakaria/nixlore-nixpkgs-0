From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 30 Apr 2026 18:00:04 +0000
Message-ID: <482821.c4354903786@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4354903786
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for all this work! Your commits will need a bit of work before it can be merged. I think you can do this by squashing all of these together into the initial commit (as the latter commits are amendments to the original work).

I'd also suggest that you split out the `anthropic: claude-code` changes into a commit after the (squashed) changes to vscode-extensions. Why? The claude-code change depends on the vscode-extensions change and putting it in a standalone commit provides an obvious template for migrating other clients.

If you haven't done this before, the tools are "git rebase -i" to squash, then again to `split` out the anthropic part. You might consider using the [jujutsu vcs](https://www.jj-vcs.dev/latest/) which puts a more usable interface atop Git (and undo for when something goes wrong).
