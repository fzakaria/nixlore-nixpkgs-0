From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: fix the mimalloc flag
Date: Mon, 02 Feb 2026 23:41:11 +0000
Message-ID: <486282.c3837845383@nixpkgs.nixlore.dev>
In-Reply-To: <486282@nixpkgs.nixlore.dev>
References: <486282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486282#issuecomment-3837845383
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run a nixpkgs review when you have a moment ?

I am really surprised this doesn't generate a compile time failure. On the PR you linked it removes the feature completely. If something doesn't have a certaim feature, I dont understand how it can accept the flag 

But good catch ! Thank you for the PR.
