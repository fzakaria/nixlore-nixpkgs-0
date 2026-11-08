From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Sun, 08 Nov 2026 02:44:08 +0000
Message-ID: <583310.c6716317416@nixpkgs.nixlore.dev>
In-Reply-To: <583310@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#issuecomment-6716317416
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah well, there are quite a few more failures on Darwin. To be honest I think it's probably not worth the time looking into each one and/or skipping them, I'd suggest disabling the tests on Darwin (`doCheck = !stdenv.hostPlatform.isDarwin;`)
