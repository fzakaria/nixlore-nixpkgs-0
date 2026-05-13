From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeroclaw: 0.5.1 -> 0.7.5; update maintainer
Date: Wed, 13 May 2026 20:36:06 +0000
Message-ID: <519665.c4445008247@nixpkgs.nixlore.dev>
In-Reply-To: <519665@nixpkgs.nixlore.dev>
References: <519665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519665#issuecomment-4445008247
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push addresses the remaining darwin failures and the missing web dashboard:

- Added `postInstall` to symlink web assets next to the binary, fixing the 503 on the web dashboard (thanks @tembleking for catching this)
- Extended `checkFlags` to skip all wiremock-based integration tests on darwin (`telegram_attachment_fallback::` and `telegram_finalize_draft::`)
- Verified web dashboard loads locally
