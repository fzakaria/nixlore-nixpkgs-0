From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: enable structuredAttrs
Date: Tue, 27 Oct 2026 09:21:41 +0000
Message-ID: <579467.c6438148552@nixpkgs.nixlore.dev>
In-Reply-To: <579467@nixpkgs.nixlore.dev>
References: <579467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579467#issuecomment-6438148552
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package is unreproducible because of the date leakage. Date need to be fixed

I'm aware, see https://github.com/NixOS/nixpkgs/issues/579448. Unfortunately not trivial to patch as the date is embedded in a dependency of a dependency. I have more of the unreproducibility issues in the queue, as I notice a lot of stuff while going after all of go and rust.
Figured I'd open these anyway, they are not much harder to verify than no change at all and don't need to block on proper reproducibility fixes.
