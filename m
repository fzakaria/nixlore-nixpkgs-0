From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 15:02:08 +0000
Message-ID: <495221.r3870485801@nixpkgs.nixlore.dev>
In-Reply-To: <495221@nixpkgs.nixlore.dev>
References: <495221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495221#pullrequestreview-3870485801
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I made a few more suggestions. When you make changes now, you can use
```sh
git add <files>
git commit --amend 
git push --force-with-lease
```
to have your changes added to the most recent commit (so, the package init one). that should make it easier to edit for you.
It looks like you made another commit in the meantime, I'll try to show you rebase after these changes.

It will be significantly easier than rebasing would've been last time, since there's no other commits in between yours now
