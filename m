From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 12:22:06 +0000
Message-ID: <584626.c6721427631@nixpkgs.nixlore.dev>
In-Reply-To: <584626@nixpkgs.nixlore.dev>
References: <584626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584626#issuecomment-6721427631
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as this backport is not needed for `release-26.05`. The reported crash requires Brave built against a newer Qt than the session (unstable Brave on Qt 6.12 with a 26.05 session on Qt 6.11); the 26.05 package is built against the matching Qt 6.11.2. The fix is merged in `master` via #584621.
