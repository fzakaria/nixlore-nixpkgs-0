From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: 1.7.1 -> 1.8.4
Date: Tue, 06 Oct 2026 00:00:10 +0000
Message-ID: <570586.c6005966331@nixpkgs.nixlore.dev>
In-Reply-To: <570586@nixpkgs.nixlore.dev>
References: <570586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570586#issuecomment-6005966331
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks a lot for the PR!
A few things:
Generally, it is often advisable to keep (package update) PRs separated, one PR per update, to ease reviewing. There are some exceptions here and there of course, but in this case I think nothing should prevent splitting the PR.
Also, there's already an open PR for the pcsclite update here: https://github.com/NixOS/nixpkgs/pull/524919
Since the pcsclite is a simple version bump and the sole reason why this PR would have to target staging instead of master, I'd suggest removing the pcsclite update from this PR and only keeping the ccid update.
Also, would you mind changing your commit message(s) to adhere to our conventions? They're outlined here: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
Same goes for the PR title. In this case, it should be `ccid: 1.7.1 -> 1.8.4`
