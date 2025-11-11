From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: 1.54.0 -> 1.56.1
Date: Tue, 11 Nov 2025 13:43:00 +0000
Message-ID: <460313.c3516993345@nixpkgs.nixlore.dev>
In-Reply-To: <460313@nixpkgs.nixlore.dev>
References: <460313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460313#issuecomment-3516993345
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like 0.0.35 is the last version that depends on a ~1.55.0 playwright version. I can pin to that version instead.

Can you also wrap playwright-mcp binary with env var PWMCP_PROFILES_DIR_FOR_TEST set to some temp directory, this should fix https://github.com/NixOS/nixpkgs/issues/443704#issuecomment-3302474882
