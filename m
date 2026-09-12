From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-grafana: 0.14.0 -> 1.1.0 (backport https://github.com/NixOS/nixpkgs/issues/552189) CVE-2026-19516
Date: Sat, 12 Sep 2026 23:05:57 +0000
Message-ID: <552639.c5649290157@nixpkgs.nixlore.dev>
In-Reply-To: <552639@nixpkgs.nixlore.dev>
References: <552639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552639#issuecomment-5649290157
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thunze is the pr okay now?

No, since you also have to include every other commit that was before in master but not in the release branch, for it to work properly, and then CI will remove the blocking review.
