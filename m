From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Exodus to latest version
Date: Fri, 09 Jan 2026 16:20:25 +0000
Message-ID: <478411.c3729647707@nixpkgs.nixlore.dev>
In-Reply-To: <478411@nixpkgs.nixlore.dev>
References: <478411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478411#issuecomment-3729647707
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you can working on this one, just rewrite the git history and squash all of your commits into a single one, the commit should say what *lylythechosenone* mentioned: `exodus: 25.28.4 -> 26.1.5` :)

You can do this by either using `git rebase` or simpler `git reset HEAD~3` (for your 3 commits), creating a new commit and then `git push --force-with-lease`.
