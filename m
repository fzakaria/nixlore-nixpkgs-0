From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit subtests and fetching with `leaveDotGit = true` fails if Git has `withBreakingChanges = true`
Date: Wed, 07 Oct 2026 13:46:10 +0000
Message-ID: <571319.c6039307723@nixpkgs.nixlore.dev>
In-Reply-To: <571319@nixpkgs.nixlore.dev>
References: <571319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571319#issuecomment-6039307723
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same symptoms – and therefore presumably the same failure mode – also appears with:

* `tests.fetchgit.leave-git`
* `tests.fetchgit.submodule-deep`
* `tests.fetchgit.submodule-leave-git`
* `tests.fetchgit.submodule-leave-git-deep`
