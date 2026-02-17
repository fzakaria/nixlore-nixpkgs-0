From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `lib.trivial.version` with `lib.trivial.release`
Date: Tue, 17 Feb 2026 22:05:30 +0000
Message-ID: <490978.c3917314590@nixpkgs.nixlore.dev>
In-Reply-To: <490978@nixpkgs.nixlore.dev>
References: <490978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490978#issuecomment-3917314590
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now merging is probably helpful. For the release schedule it wouldn't directly be a blocker, but would be a problem if we require a staging cycle (on the release branch) after branch-off, as most likely changing the release number via staging would lead to a start of staging-next at branch-off. I'd say it's not ideal, but not blocking.
