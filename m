From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add a shebang to the stats comparison script
Date: Thu, 28 Aug 2025 08:48:50 +0000
Message-ID: <437697.c3232561098@nixpkgs.nixlore.dev>
In-Reply-To: <437697@nixpkgs.nixlore.dev>
References: <437697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437697#issuecomment-3232561098
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something of hypothetical or actual value? Aka, why would you try to run this script isolated? You will need to set up the before / after folders correctly to make any sense of it - but once you do, it would be very easy to just run `nix-build ci -A eval.compare ...` with the right arguments. This has a lot better interface, because you need to pass these folders as arguments, while the script expects them as environment variables.

Maybe the pr was made because this option wasn't obvious?

https://github.com/NixOS/nixpkgs/tree/master/ci/eval we only document the full eval here.
