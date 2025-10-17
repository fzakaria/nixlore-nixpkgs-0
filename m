From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] forgejo: 12.0.4 -> 13.0.0
Date: Fri, 17 Oct 2025 00:59:31 +0000
Message-ID: <452694.r3347622522@nixpkgs.nixlore.dev>
In-Reply-To: <452694@nixpkgs.nixlore.dev>
References: <452694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452694#pullrequestreview-3347622522
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Note that this regresses our `checkPhase` as noted in <https://github.com/NixOS/nixpkgs/pull/452623#pullrequestreview-3347606927>. The fix for that is in #452772, which will get backported too.

Note that this is not something to worry about as an end-user at runtime. The resulting binaries are bit-identical.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
