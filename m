From: "kim0" <kim0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: 6.25.0 -> 6.26.0, make parametrizable
Date: Sat, 30 May 2026 00:16:44 +0000
Message-ID: <520348.r4393661289@nixpkgs.nixlore.dev>
In-Reply-To: <520348@nixpkgs.nixlore.dev>
References: <520348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520348#pullrequestreview-4393661289
X-GitHub-Login: kim0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks @NIKDISSV-Forever — confirmed `enableLibcpuid` and `enableSecureJit` are both removed, and the remaining `cmakeFlags` all map to real options in xmrig v6.26.0. Appreciate you verifying the `withTls = false` build too.

LGTM, approving. The pending darwin checks are just the ofborg build farm (backlogged repo-wide right now), not a merge gate — all required CI is green.

Reviewed-by: kim0 <kim0@users.noreply.github.com>
