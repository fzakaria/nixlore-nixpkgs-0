From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local comparison with baseline
Date: Wed, 10 Sep 2025 12:34:06 +0000
Message-ID: <441746.c3274764510@nixpkgs.nixlore.dev>
In-Reply-To: <441746@nixpkgs.nixlore.dev>
References: <441746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441746#issuecomment-3274764510
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, TIL about `builtins.storePath`. Rewrote the whole PR description (and the fix) - my previous approach was not even close.

This should now work correctly - and also remove the odd `readlink` workarounds we had in CI. Tested locally, let's see what CI says.
