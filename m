From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 16.23.1 -> 16.28.0
Date: Sun, 18 Jan 2026 14:32:21 +0000
Message-ID: <480463.c3765357008@nixpkgs.nixlore.dev>
In-Reply-To: <480463@nixpkgs.nixlore.dev>
References: <480463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480463#issuecomment-3765357008
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit in your new PR doesn't contain any changes.

A simpler solution here would have been to use `git rebase` followed by a `git push --force-with-lease`.

In our case, we only care about the latest commit so it would have been something like:
`git rebase -i HEAD~1`, then you would use `reword`, `git rebase --continue` to finish the rebase and `git push --force-with-lease` to push your renamed commit.

For your new PR, you should apply the same changes as you did in this PR, stage them and simply use `git commit --amend`.
