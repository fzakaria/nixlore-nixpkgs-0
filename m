From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Tue, 14 Jul 2026 15:43:54 +0000
Message-ID: <494634.r4696041339@nixpkgs.nixlore.dev>
In-Reply-To: <494634@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#pullrequestreview-4696041339
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine for what it is.  I do worry about the long term impact of adding flag overrides that never get cleaned up as opposed to patches fixing the issue that will get noticed and removed on updates, though…

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
