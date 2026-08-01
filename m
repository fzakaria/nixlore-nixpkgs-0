From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rust-analyzer-unwrapped: 2026-04-27 -> 2026-06-01
Date: Sat, 01 Aug 2026 22:27:45 +0000
Message-ID: <528015.r4835928477@nixpkgs.nixlore.dev>
In-Reply-To: <528015@nixpkgs.nixlore.dev>
References: <528015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528015#pullrequestreview-4835928477
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With 2026-04-27 I was noticing a similar panic cycle described in: https://github.com/rust-lang/rust-analyzer/issues/21610. (which causes very high CPU usage)

This update fixes the problem for me, even though the [commit](https://github.com/rust-lang/rust-analyzer/pull/21627) that was intended to fix the problem was released in 2026-02-16.

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
