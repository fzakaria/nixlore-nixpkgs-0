From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Mon, 21 Jul 2025 17:28:04 +0000
Message-ID: <426629.c3097685943@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3097685943
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Once aarch64-linux is done, the linux kernel will need to be handled for darwin. Once we have that, there will be 36 attributes remaining to fix on darwin. That's doable.

Of these 36 darwin attributes, 4 actually hit assertions in the linux kernel part as well. I opened a bunch of PRs for 31 of the others, too. Except for `opensmalltalk-vm`, and as mentioned earlier all the `pkgsi686Linux` and everything related to the linux kernel in general - all done.
