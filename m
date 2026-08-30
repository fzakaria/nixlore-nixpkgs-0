From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: strip pnpm install state from outputs
Date: Sun, 30 Aug 2026 18:04:19 +0000
Message-ID: <556271.c5470365561@nixpkgs.nixlore.dev>
In-Reply-To: <556271@nixpkgs.nixlore.dev>
References: <556271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556271#issuecomment-5470365561
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we actually need this change. It adds hidden behavior (and is itself a bit complex), touches a tiny number of packages, and adds new flags to disable itself.

I think we need to be cautious about the wave of AI-driven changes, especially when they come from new (or non-) maintainers.
