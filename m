From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cartopy: fix build
Date: Fri, 08 May 2026 15:08:29 +0000
Message-ID: <517131.c4407490243@nixpkgs.nixlore.dev>
In-Reply-To: <517131@nixpkgs.nixlore.dev>
References: <517131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517131#issuecomment-4407490243
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had a crack at it, and yes they're pretty spread about. I tried reducing the scope to a sanity check with `enabledTestPaths` instead of playing whack-a-mole with `disableTest(Path)s`, but the tests really do not like that. Could you add a `pythonImportsCheck`, preferably with a few entries, as a smell test at least? It runs even if `doCheck = false`
