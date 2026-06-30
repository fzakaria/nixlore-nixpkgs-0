From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 30 Jun 2026 10:03:20 +0000
Message-ID: <535860.c4842171043@nixpkgs.nixlore.dev>
In-Reply-To: <535860@nixpkgs.nixlore.dev>
References: <535860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535860#issuecomment-4842171043
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 25.11 is expected to be deprecated end of today

This is only worth backporting if it'll resolve conflicts for future backports. If there will be no future backports to 25.11, then no, this _isn't_ worth backporting.

Aside: how does one stay in the loop with these kinda timelines?[^1] I followed https://github.com/NixOS/nixpkgs/issues/504935, but felt out of the loop since then 😁 

[^1]: I was aware it's been deprecated since 26.05 became "stable" and would go unmaintained ~now, just based on historical precedent. But I didn't have any idea where the exact timeline or discussions were happening.
