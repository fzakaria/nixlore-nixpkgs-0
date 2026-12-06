From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sun, 06 Dec 2026 18:05:19 +0000
Message-ID: <591060.c7462174549@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7462174549
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, to that effect: might it make sense to use the pinned/frozen gcc 4.x stepping stone in the normal gcc bootstrap chain instead of normal stdenv for microhs? This might allow us to use fewer patches because it’s a more era-appropriate CC for microhs, and then *does* get us a truly frozen bootstrap chain that doesn’t require regular maintenance
