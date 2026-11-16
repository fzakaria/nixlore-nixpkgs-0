From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] playwright-driver, python3Packages.playwright: 1.64.1 -> 1.65.0
Date: Mon, 16 Nov 2026 13:11:10 +0000
Message-ID: <585789.c6917362475@nixpkgs.nixlore.dev>
In-Reply-To: <585789@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789#issuecomment-6917362475
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be be worthwhile bumping this to [1.65.1](https://github.com/microsoft/playwright-python/releases/tag/v1.65.1) now as this is a security release:
> 
> > The bundled Node.js 26.13.1 is a [security release](https://github.com/nodejs/node/releases/tag/v26.13.1) with fixes in tls, http, https and http2. The driver uses Node.js for its own network connections, for example connect_over_cdp to a wss:// endpoint."

We don't use bundled Node.js, so this patch irrelivant for us, but the next one https://github.com/microsoft/playwright-python/releases/tag/v1.65.2 is important because it includes a new chromium version with security fixes.

This pr should be also backported into the release.
