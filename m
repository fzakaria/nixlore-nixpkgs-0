From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] copyparty: 1.20.8 -> 1.20.10
Date: Sat, 28 Feb 2026 00:50:13 +0000
Message-ID: <494988.r3869772431@nixpkgs.nixlore.dev>
In-Reply-To: <494988@nixpkgs.nixlore.dev>
References: <494988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494988#pullrequestreview-3869772431
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

None of these issues should stop this PR because they're minor and this is a security fix. Fix if you can do quickly, otherwise just keep in mind for the future:

- Commit message says `1.20.8 -> 1.20.10`, but this is actually upgrading `1.19.23 -> 1.20.10`
- This should have every update commit from 1.19.23 -> 1.20.8, not just the most recent one (almost the same issue as above)

and thank you for doing the work :)

Reviewed-by: shelvacu <shelvacu@users.noreply.github.com>
