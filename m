From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add: nightdiamond cursor
Date: Tue, 23 Sep 2025 17:55:38 +0000
Message-ID: <445590.c3325010504@nixpkgs.nixlore.dev>
In-Reply-To: <445590@nixpkgs.nixlore.dev>
References: <445590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445590#issuecomment-3325010504
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first things first:
- we have title conventions here, for both commits and PRs (see the contributing docs in the last checklist item). the correct format should be `PACKAGE: init at VERSION` for package addition and `maintainers: add USERNAME` for maintainer addition (substitute as necessary)
- each commit should be a) self-sustaining (shouldn't depend on its children) and b) only containing one part of the content. regroup your edits into two commits: first the maintainer one, then the package one 
- and **do not** merge inside PR branches, they must remain linear. if you really need fresh `master`, just rebase your branch

may `git rebase -i`, `git commit --amend` and `git push --force-with-lease` be with you
