From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniflux: 2.2.16 -> 2.2.17, remove apparmor from tests
Date: Sat, 14 Feb 2026 17:20:12 +0000
Message-ID: <490278.r3802187508@nixpkgs.nixlore.dev>
In-Reply-To: <490278@nixpkgs.nixlore.dev>
References: <490278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490278#pullrequestreview-3802187508
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am fine with the apparmor removal from `nixos/tests/miniflux` for now. And unless things suddenly improve over the next few months, we may as well just remove apparmor from `nixos/miniflux` too.

Not a huge fan of having stuff in a module that we are unable or unwilling to support.

Thanks!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
