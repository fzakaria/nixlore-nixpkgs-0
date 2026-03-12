From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-cli: init at 0.1.1
Date: Thu, 12 Mar 2026 18:02:40 +0000
Message-ID: <490230.c4048844592@nixpkgs.nixlore.dev>
In-Reply-To: <490230@nixpkgs.nixlore.dev>
References: <490230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490230#issuecomment-4048844592
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current `master` and pushed a follow-up update.

I bumped `playwright-cli` to `0.1.1`, removed the old `skipBulkUpdate` rationale, and wrapped the package with `PLAYWRIGHT_BROWSERS_PATH` pointing at nixpkgs `playwright-driver` browsers rather than `PLAYWRIGHT_MCP_EXECUTABLE_PATH`, since this package is the Playwright CLI wrapper rather than the MCP server.

I also verified the built result with `playwright-cli open https://example.com`.
