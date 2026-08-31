From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Mon, 31 Aug 2026 15:59:41 +0000
Message-ID: <537433.c5480944407@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-5480944407
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering that all underlying PRs have been merged since, do you think this PR is ready for review now?

I'm still not happy with how the wrapping is being done, and that's pretty fundamental. Maybe that can be left in an incomplete-but-not-troublesome state, though - something like `wasm-component-ld` not being wrapped (so you can't inject wasm-specific args through the wrapper) could be acceptable?
