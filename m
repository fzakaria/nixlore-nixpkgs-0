From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Tue, 22 Sep 2026 03:37:40 +0000
Message-ID: <551713.c5770852194@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5770852194
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This supports missing `npx` as the explanation for this startup failure. Supplying npm/npx and retesting the MCP has not yet been done. Is npm/npx intended to be a user-provided dependency, or could it be included in the application's runtime PATH?

I think it makes sense to include it in the application runtime rather than require users to provide it. Since `nodejs-slim` is already on the runtime `PATH`, adding `nodejs-slim.npm` should be enough to make `npm`/`npx` available for MCP configs.
