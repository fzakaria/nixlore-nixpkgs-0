From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Tue, 09 Jun 2026 12:23:19 +0000
Message-ID: <529907.c4659666054@nixpkgs.nixlore.dev>
In-Reply-To: <529907@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907#issuecomment-4659666054
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would a `for` loop over `*.cabal`, then running sed inside the loop be easier? It's marginally slower but naturally handles the empty case.
