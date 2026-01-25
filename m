From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: patch to fix nix specific crash on startup
Date: Sun, 25 Jan 2026 23:27:09 +0000
Message-ID: <483506.c3797396544@nixpkgs.nixlore.dev>
In-Reply-To: <483506@nixpkgs.nixlore.dev>
References: <483506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483506#issuecomment-3797396544
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing (running and re-running multiple times, since race-conditions are notoriously hard to reproduce), this seems to have fixed it. Not only from the test, but the code makes sense, and I see how it fixes the issue.

Thanks a lot!

Furthermore, I wonder if it is not possible to upstream those patches, instead of keep doing it just for nixpkgs. Someonce could try that too.
