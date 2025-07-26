From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Fix dangling symlinks build failure
Date: Sat, 26 Jul 2025 18:19:38 +0000
Message-ID: <426971.c3122197846@nixpkgs.nixlore.dev>
In-Reply-To: <426971@nixpkgs.nixlore.dev>
References: <426971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426971#issuecomment-3122197846
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is future cleanup, not a blocker.

If this build failure had been noticed during review of #411775 (I assume it was missed because Vagrant is unfree), then this would have been a blocker for #411775. But now we have a package that doesn’t build and I’m just reverting it to the same state it was in when it was building and working. There shouldn’t be anything controversial about this.
