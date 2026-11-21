From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftc: only add the wrapped compiler's libc flags for its own target
Date: Sat, 21 Nov 2026 12:06:22 +0000
Message-ID: <591229.r6005076281@nixpkgs.nixlore.dev>
In-Reply-To: <591229@nixpkgs.nixlore.dev>
References: <591229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591229#pullrequestreview-6005076281
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The whole wrapped compiler’s flags thing will need to be revisited to support cross-compilation via `pkgsCross`, but this looks good to support xtool on Linux.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
