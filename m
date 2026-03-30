From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] [Backport release-25.11] Gnome updates 2026-02-14
Date: Mon, 30 Mar 2026 21:30:44 +0000
Message-ID: <495324.c4158307420@nixpkgs.nixlore.dev>
In-Reply-To: <495324@nixpkgs.nixlore.dev>
References: <495324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495324#issuecomment-4158307420
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR's base branch is set to `release-25.11`, and this PR causes 531 rebuilds. Please consider whether this PR causes a mass rebuild according to [our conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions). If it does cause a mass rebuild, please [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to [the right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) (probably `staging-25.11`). If it does not cause a mass rebuild, this message can be ignored.

This is because I now added all other Gnome updates that happened to master but did not arrive in stable. However, if we can merge some of those individual backport PRs (see initial message) the number of commits to review as well as the number of rebuilds will go down.
