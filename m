From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: fix vlan/bridge cleanup
Date: Sun, 03 May 2026 15:54:12 +0000
Message-ID: <515874.r4216501560@nixpkgs.nixlore.dev>
In-Reply-To: <515874@nixpkgs.nixlore.dev>
References: <515874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515874#pullrequestreview-4216501560
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

In the future, we could explore consolidating this logic split between the nspawn profile and vlan.py. I originally wrote it this way so nspawn profiles would work outside of the test driver (because vlan.py is tied to the test driver). Cleanup would sure be simpler (and lock free) if this logic could live in vlan.py, though!

Reviewed-by: jfly <jfly@users.noreply.github.com>
