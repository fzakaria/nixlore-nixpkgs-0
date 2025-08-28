From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_91: drop
Date: Thu, 28 Aug 2025 22:00:01 +0000
Message-ID: <437382.c3235072732@nixpkgs.nixlore.dev>
In-Reply-To: <437382@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382#issuecomment-3235072732
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 140 you can rebase `pkgs/build-support/build-mozilla-mach/142-relax-apple-sdk.patch`. Out darwin sdks are just lagging behind and Mozilla updates the requirement regularly because Apple depublishes old SDKs.
