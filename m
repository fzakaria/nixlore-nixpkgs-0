From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell.compiler.ghc{96,98,=E2=80=A6}:_drop_obs?= =?utf-8?q?olete_workaround_on_darwin?=
Date: Sun, 17 May 2026 12:30:51 +0000
Message-ID: <520191.r4305427600@nixpkgs.nixlore.dev>
In-Reply-To: <520191@nixpkgs.nixlore.dev>
References: <520191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520191#pullrequestreview-4305427600
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Did not test all minor versions, but all majors except 9.8.4 build. Assuming the GHC 9.8 failure was just flakiness and seeing that 9.6 and 9.10 build fine, I'd say LGTM.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
