From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nordvpn: fix DNS leak outside the tunnel
Date: Mon, 02 Nov 2026 17:44:43 +0000
Message-ID: <582251.r5740795552@nixpkgs.nixlore.dev>
In-Reply-To: <582251@nixpkgs.nixlore.dev>
References: <582251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582251#pullrequestreview-5740795552
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh, yikes. Thanks for finding and fixing this.

Perhaps you can shorten the commit message:

```
nixos/nordvpn: fix DNS leak outside the tunnel

Allow SetLinkDomains, SetLinkDefaultRoute, SetLinkDNSSEC and
RevertLink in the polkit rule so that DNS queries go through the
nordlynx tunnel.

Assisted-by: Claude Code (Claude Opus 5.5)
```
