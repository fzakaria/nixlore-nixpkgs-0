From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_.git-blame-ignore-revs:_add_treewides_by_=C3=A9?= =?utf-8?q?clairevoyant?=
Date: Fri, 12 Sep 2025 17:09:55 +0000
Message-ID: <442392.c3286147711@nixpkgs.nixlore.dev>
In-Reply-To: <442392@nixpkgs.nixlore.dev>
References: <442392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442392#issuecomment-3286147711
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, these are not commits that should be in the ignore file. Imho, the file should be used for changes reformatting the whole file or so - where using git blame immediately becomes *useless*. But in these cases - I only checked a handful of commits - you only touched a single line in each case. I think these should show up in git blame.

I mean.. these are not purely reformatting, but actually change something, right? For example `pythonImportCheck` -> `pythonImportsCheck` will actually *run* the check, where it didn't before? So this seems important to know when blaming to understand what changed in a package.
