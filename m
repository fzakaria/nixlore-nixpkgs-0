From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_*: various updates
Date: Mon, 19 Oct 2026 21:38:24 +0000
Message-ID: <569968.c6277963707@nixpkgs.nixlore.dev>
In-Reply-To: <569968@nixpkgs.nixlore.dev>
References: <569968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-6277963707
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working build using the approach from that NetBSD pkgsrc I'd be happy to contribute if desired -- we'd need to bump esbuild in nixpkgs and accept fetching a few specific packages from npm ourselves (either with direct fetchurl calls or a custom package.json/lock), but it works flawlessly if you don't think about it being an ugly hack. 😅
