From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: pre-seed QueueingSystemEnabled to prevent legacy mode
Date: Sun, 10 May 2026 00:28:26 +0000
Message-ID: <518449.r4258643065@nixpkgs.nixlore.dev>
In-Reply-To: <518449@nixpkgs.nixlore.dev>
References: <518449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518449#pullrequestreview-4258643065
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the iteration. The structural refactor and module comment look clean, and the release-notes wording reads well.

Three things are still outstanding from my previous review:
- **The test scope was not addressed.** The differential test was not implemented. The variable names and comments read like it was, but `empty_conf` and `nonempty_conf` are never compared.
- **CI is still red on the same lint check.** Second push in a row where you didn't run `nix fmt` locally. This is one easy command from project root. Please don't ask reviewers to spend their time on a PR that hasn't cleared basic automated checks like that.
- **The PR description still says "qBittorrent ~5.0".** Wasn't touched. Goes into the squash-merge commit message. Should be 4.3.0.

Renewing my offer from the previous review: I'm happy to take this over if that would be cleaner than another iteration.
