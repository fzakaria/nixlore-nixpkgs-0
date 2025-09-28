From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Sun, 28 Sep 2025 23:15:20 +0000
Message-ID: <432446.c3344386699@nixpkgs.nixlore.dev>
In-Reply-To: <432446@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#issuecomment-3344386699
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @izelnakri can you incoperate the review feedback?

This PR didnt get sufficient reviews for a while and now life issues got in the way, I'm too busy to do any development/programming to even evaluate sufficiently if the requested changes are good changes.

> for sake of grep-discoverability, could you use the setupHook = ./setup-hook.sh; pattern?

@pbsds would this achieve the exact same functionality as `postInstall`? Is there a difference? What commands/tests can I use the debug the intended changes would be correct?
