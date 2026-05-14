From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.96.5 -> 1.98.0
Date: Thu, 14 May 2026 10:25:57 +0000
Message-ID: <517099.c4449827805@nixpkgs.nixlore.dev>
In-Reply-To: <517099@nixpkgs.nixlore.dev>
References: <517099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517099#issuecomment-4449827805
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://tailscale.com/changelog:

> Note: 1.98.0 was a [release candidate](https://tailscale.com/docs/reference/tailscale-client-versions#release-candidate-track) intended for testing only.

> Note: 1.98.1 introduced a regression in the interaction between Tailscale and MagicDNS on Linux. The Linux release has been withdrawn pending a fix.

...and what I assume is that MagicDNS regression (which I think is https://github.com/tailscale/tailscale/issues/19730 upstream) is making Tailscale mostly unusable on my system.

Maybe this should be reverted? Assuming I found the right upstream bug for it, they mention the MagicDNS regression can be triggered by link state changes, but I seem to be triggering it with link (IP) address changes: seems easy enough to trigger 26.05 probably shouldn't have this version of Tailscale in it.
