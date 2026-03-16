From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Mon, 16 Mar 2026 20:50:12 +0000
Message-ID: <470920.c4070514620@nixpkgs.nixlore.dev>
In-Reply-To: <470920@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#issuecomment-4070514620
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-470920-to-release-25.11 origin/release-25.11
cd .worktree/backport-470920-to-release-25.11
git switch --create backport-470920-to-release-25.11
git cherry-pick -x f199f53d010984717c09b62da392757aca83fc06 bad587bc208c1fe6c05f74c86b1414063adbb704 21b26027c9b8dcdf2a0d1a65a7e02fb301d962d2 d304fa415953fcabda31c7e9a4bb13cfe82e8668
```
