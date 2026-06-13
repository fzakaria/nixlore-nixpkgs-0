From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: only enable 32-bit support on x86_64
Date: Sat, 13 Jun 2026 16:54:24 +0000
Message-ID: <531320.r4491726489@nixpkgs.nixlore.dev>
In-Reply-To: <531320@nixpkgs.nixlore.dev>
References: <531320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531320#pullrequestreview-4491726489
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @aij can you test? thanks.

Yes, this fixes it on ARM64. In fact it now evaluates to the same derivation as before #486928 so it didn't even require a rebuild.

Reviewed-by: aij <aij@users.noreply.github.com>
