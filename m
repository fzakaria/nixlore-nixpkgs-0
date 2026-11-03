From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: add git-remote-entire helper
Date: Tue, 03 Nov 2026 02:40:32 +0000
Message-ID: <577185.c6594054171@nixpkgs.nixlore.dev>
In-Reply-To: <577185@nixpkgs.nixlore.dev>
References: <577185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577185#issuecomment-6594054171
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the nixpkgs process, we need to wait for a commiter to look into it and merge. But since it's been a week let me post it on Discourse, so it is more likely someone gives this a look.

- [I opened a PR, how do I get it merged](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#i-opened-a-pr-how-do-i-get-it-merged)
- [How can I get a committer to look at my PR?](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-can-i-get-a-committer-to-look-at-my-pr)

--- 

PS. Even after merged to master this needs to get into `nixpkgs-unstable` and-then/or `nixos-unstable` as things get build by the infra. On nixpkgs we have the power to override so we can patch packages and build them locally while we wait for PRs to get merged if you really need a change/fix on a specific config.
