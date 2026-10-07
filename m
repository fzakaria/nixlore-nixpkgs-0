From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 2.0.0 -> 2.1.0
Date: Wed, 07 Oct 2026 10:11:34 +0000
Message-ID: <553426.c6035761397@nixpkgs.nixlore.dev>
In-Reply-To: <553426@nixpkgs.nixlore.dev>
References: <553426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553426#issuecomment-6035761397
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on x86_64-linux (NixOS unstable), applied on top of current master.

- Builds fine; completions (bash, zsh, fish) and man pages are installed. `himalaya.desktop` is no longer installed, which matches upstream dropping `assets/` in 2.1.0.
- The binary now reports `+maildir +pimdir` in addition to the previous features.
- Used it against a Gmail account over IMAP and SMTP as a drop-in replacement for 2.0.0 (listing, searching, reading, attachments, flags, copy/move, sending): no regressions, only the changes announced in the changelog.

Two questions to help this move forward:

- On the thread about the executable name: the branch still has the Aug 16 commit, so the change mentioned on Aug 21 does not seem to be pushed. Is anything else blocking?
- 2.2.1 is out now. Would you rather bump this PR or do it in a follow-up?

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.
