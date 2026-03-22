From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 22 Mar 2026 11:39:45 +0000
Message-ID: <446307.c4106082573@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4106082573
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added when I was trying to get all cscli subcommands to work. I'd have to go digging to remind myself which one exactly though 😅. It's definitely not needed for common operation.

As a side note may I suggest we keep a persistent commit history in the branch while the PR isn't ready (ie no rebase squash) and we only squash everything at the very end. This will make it easier to keep track of changes for everyone. Rebasing the complete branch on top of latest master or unstable isn't a problem of course.
