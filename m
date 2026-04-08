From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Wed, 08 Apr 2026 16:52:12 +0000
Message-ID: <460845.c4207952081@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#issuecomment-4207952081
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed while going through your comments that the current version is a breaking change (`microhs` moved to `haskell.compiler.microhs`).
Since `ghc` is re-exported at the top-level, I'll add `microhs` back as an alias to `haskell.compiler.microhs`.
