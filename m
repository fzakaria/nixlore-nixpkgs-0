From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 23:45:16 +0000
Message-ID: <480960.c3764487917@nixpkgs.nixlore.dev>
In-Reply-To: <480960@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#issuecomment-3764487917
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this issue, i'm definitely not be best at doing nix 😅

@MattSturgeon I am opened for suggestions to improve theses tests, but I don't see anything other than going all in with a nixosTests + screenshot, which seems super heavy ...and still require you to actually check nothing has gone wrong. I also remember seeing this pattern within another package, so I'm pretty such this isn't the only package doing a test you need to actually run 🤔
