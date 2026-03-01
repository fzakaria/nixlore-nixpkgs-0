From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian-cli: init at 0.2.2
Date: Sun, 01 Mar 2026 18:38:59 +0000
Message-ID: <486424.c3980732987@nixpkgs.nixlore.dev>
In-Reply-To: <486424@nixpkgs.nixlore.dev>
References: <486424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486424#issuecomment-3980732987
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue tracking the actual Obsidian CLI is #489339; this PR (title and body) and its commit (message and content) should have their "obsidian-cli" renamed to "notesmd-cli".  You can do the latter and resolve the other issues noted in the comments by:
`git reset --soft HEAD~2` (since you accidentally made two commits)
[make the relevant changes to the commit, including renaming everything and adding yourself to the maintainers lists]
[`git add` your new changes]
`git commit` (with the new message)
`git push --force` (to override your old commits)
