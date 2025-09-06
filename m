From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 18:33:09 +0000
Message-ID: <440410.c3262956047@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3262956047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I’m wondering if the thing where 9.4 needs 9.0 to bootstrap got fixed and we don’t need `subopt.bash` for AArch64 after all…

I think this was answered by @sternenseemann in https://github.com/NixOS/nixpkgs/pull/381265#discussion_r2323188133. Being a good citizen I still tried - and failed, ofc. So I do think we still need 9.0 to bootstrap 9.4.
