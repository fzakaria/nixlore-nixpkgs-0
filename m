From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qelectrotech: fix build and resource paths
Date: Mon, 29 Jun 2026 15:06:58 +0000
Message-ID: <533961.c4834029635@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961#issuecomment-4834029635
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be upstreamed?

Yes, the Qt-only replacement patch should be upstreamable. It fixes the `BUILD_WITH_KF5=OFF` build path by replacing the remaining KF5 color widgets.

The resource-path/wrapper and installPhase bits are nixpkgs-specific packaging adjustments, but the widget fallback itself should make sense upstream. I can try to submit that upstream separately; I would still prefer to keep this PR
unblocked because qelectrotech currently does not build on master and this fixes the nixpkgs package in the meantime.
