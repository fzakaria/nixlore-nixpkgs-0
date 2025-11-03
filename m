From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix for non-musl
Date: Mon, 03 Nov 2025 00:18:55 +0000
Message-ID: <457933.c3478542104@nixpkgs.nixlore.dev>
In-Reply-To: <457933@nixpkgs.nixlore.dev>
References: <457933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457933#issuecomment-3478542104
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah nvm, musl *also* breaks on musl if pie is enabled... but thats yet another fix. This'll unbreak non-musl, so its good enough. Its too late anyways, and i can't merge until haskell eval is fixed... i'll go sleep...
