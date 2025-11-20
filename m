From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: use finalAttrs
Date: Thu, 20 Nov 2025 09:25:03 +0000
Message-ID: <463266.c3556842314@nixpkgs.nixlore.dev>
In-Reply-To: <463266@nixpkgs.nixlore.dev>
References: <463266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463266#issuecomment-3556842314
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I support adhering to good Nixpkgs practices, but PRs like these are just time wasters for reviewers leading to close to zero net benefit IMHO. It's best to bundle something like that with a version bump or in a tree-wide change.

I had to override the version of this package and had a real hard time doing it and thought I'd make it easier for the next person doing it.

I'm guessing doing this treewide is non-trivial, since sometimes this change might lead to unintended consequences.
