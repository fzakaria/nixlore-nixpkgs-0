From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mactop: 2.0.5 -> 2.0.9
Date: Sat, 07 Mar 2026 21:32:39 +0000
Message-ID: <477686.r3909717205@nixpkgs.nixlore.dev>
In-Reply-To: <477686@nixpkgs.nixlore.dev>
References: <477686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477686#pullrequestreview-3909717205
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Regarding the commits, you currently have 7 commits:
- mactop: 2.0.5 -> 2.0.6
- maintainers: add metaspartan
- 5 fixups

you should merge[^1] the last 5 with the version update commit (1st one) and then rename it to `mactop: 2.0.5 -> 2.0.9`.

[^1]: e.g. `git rebase -i HEAD~7` then move the last 5 under the 1st and then make them a `fixup`.
