From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch skb_zerocopy() to propagate the shared-frag marker
Date: Mon, 26 Oct 2026 13:56:56 +0000
Message-ID: <577937.c6417803752@nixpkgs.nixlore.dev>
In-Reply-To: <577937@nixpkgs.nixlore.dev>
References: <577937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577937#issuecomment-6417803752
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In light of no new kernel release over the weekend I'm reopening this PR; it fixes a critical vulnerability that's been public for a week now, for which there is no easy mitigation.

I've also simplified the change to vendor the patch instead of pulling the lore.kernel.org URL (hitting the endpoint has been a bit patchy for me, possibly because of anubis).
