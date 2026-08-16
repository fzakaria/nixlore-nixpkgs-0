From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgrest: 14.16 -> 14.17
Date: Sun, 16 Aug 2026 11:29:47 +0000
Message-ID: <553292.c5307210936@nixpkgs.nixlore.dev>
In-Reply-To: <553292@nixpkgs.nixlore.dev>
References: <553292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553292#issuecomment-5307210936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because of the general `doJailbreak` on this, this will happily build with `auto-update` 0.2.6, but it actually needs 0.2.7 to fix the bug it is supposed to fix. Without an update of hackage, we won't get that - but we're also not doing that soon, given the state of haskell-updates.

So essentially we can't update here.
