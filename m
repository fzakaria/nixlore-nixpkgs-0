From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.starlette: 1.3.1 -> 1.6.0
Date: Wed, 02 Sep 2026 16:31:32 +0000
Message-ID: <559145.c5512893370@nixpkgs.nixlore.dev>
In-Reply-To: <559145@nixpkgs.nixlore.dev>
References: <559145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559145#issuecomment-5512893370
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both failures are nodejs-slim, unrelated to this PR: test-crypto-authenticated expects ERR_OSSL_TAG_NOT_SET, which OpenSSL 3.6.4 (#557397) no longer raises. nodejs-slim's .drv is bit-identical with and without this change; starlette passes 1059 tests on a master base.
