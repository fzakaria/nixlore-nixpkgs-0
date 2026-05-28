From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.51.2 -> 3.53.1
Date: Thu, 28 May 2026 01:18:17 +0000
Message-ID: <519724.c4560029578@nixpkgs.nixlore.dev>
In-Reply-To: <519724@nixpkgs.nixlore.dev>
References: <519724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4560029578
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `tinysparql` wasn't buildable on staging at the time i reviewed this test, so it wasn't so trivial to gauge this PR's impact on it.

I recommend basing your PRs against staging on `git merge-base master staging` so that you can test things without too many rebuilds.
