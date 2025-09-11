From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: fix local full eval
Date: Thu, 11 Sep 2025 16:47:04 +0000
Message-ID: <442035.c3281825464@nixpkgs.nixlore.dev>
In-Reply-To: <442035@nixpkgs.nixlore.dev>
References: <442035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442035#issuecomment-3281825464
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the thing we want just stringification? `combined = "${combinedDir}";`?

No, the thing we want is to register a dependency on an existing nix/store path that is passed as an argument.
