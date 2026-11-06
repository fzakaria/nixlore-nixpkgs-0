From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-check-deps: fix build by adding system libs
Date: Fri, 06 Nov 2026 08:00:32 +0000
Message-ID: <583855.r5797307302@nixpkgs.nixlore.dev>
In-Reply-To: <583855@nixpkgs.nixlore.dev>
References: <583855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583855#pullrequestreview-5797307302
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks!
checked by building the version before this PR (fails), and succeeds with this PR. And, because i felt funny, i ran `nix-check-deps` on itself and it successfully accepts `zstd` as a used dependency :)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
