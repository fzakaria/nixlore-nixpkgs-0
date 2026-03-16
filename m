From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix inheritPath without runtimeInputs
Date: Mon, 16 Mar 2026 23:55:48 +0000
Message-ID: <499462.c4071387739@nixpkgs.nixlore.dev>
In-Reply-To: <499462@nixpkgs.nixlore.dev>
References: <499462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499462#issuecomment-4071387739
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that this is your first time contributing. You can check contributing.md in the repo for more into about the different branches that PRs should target. In this case, your PR would rebuild many VM tests and we have a specific target branch, staging-nixos, that we merge such PRs into. That branch then gets merged into master regularly (basically whenever there's a stable kernel bump, about once a week or so).

You can use git rebase to rebase your branch, and then change the target branch by using the edit button next to the PR title.
This will close and reopen the PR automatically, that's normal.
