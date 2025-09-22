From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Mon, 22 Sep 2025 16:42:58 +0000
Message-ID: <445258.c3320123493@nixpkgs.nixlore.dev>
In-Reply-To: <445258@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#issuecomment-3320123493
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before i glance at the code: please read the contributing docs on commit conventions
- squash your commits in one (or rather two, if you are adding a maintainer entry)
- name the commits accordingly: `maintainers: add USER` and `witsy: init at VERSION` (replace USER and VERSION by your `lib.maintainers` variable name and the package's version respectively)
- rename the PR, so that it matches your package init commit

May `git rebase -i`, `git commit --amend` and `git push --force` be with you
