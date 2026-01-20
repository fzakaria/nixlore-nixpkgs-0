From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Tue, 20 Jan 2026 11:45:42 +0000
Message-ID: <452978.c3772469575@nixpkgs.nixlore.dev>
In-Reply-To: <452978@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#issuecomment-3772469575
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HigherOrderLogic I've gone ahead and simplified the PR to get this merged for you.

After reviewing the build failures and the complexity introduced by splitting `forge` and `steel-interpreter` via overrides, I realized my previous suggestion led us down a rabbit hole. I've reset the branch to keep the `STEEL_HOME` environment variable change, but I reverted the package definition to a standalone derivation for the language server.
