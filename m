From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:56:41 +0000
Message-ID: <443130.c3292041644@nixpkgs.nixlore.dev>
In-Reply-To: <443130@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#issuecomment-3292041644
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think building stack will be a little bit cheaper this way also since it share at least some packages with the main 9.10 scope which would be built from scratch for 9.8.
