From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:11:34 +0000
Message-ID: <458084.r3410724128@nixpkgs.nixlore.dev>
In-Reply-To: <458084@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#pullrequestreview-3410724128
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clear no on moving back out of by-name without justification - I think it is not actually needed in this case.

Please note that @emilazy and I are working hard on moving almost *everything* into by-name in the next cycle. Thus, if there is a reason that by-name currently doesn't work here, we're happy to discuss it and see whether we can fix it here or not, yet.
