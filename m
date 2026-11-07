From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: drop, haskellPackages.sbv: remove boolector
Date: Sat, 07 Nov 2026 07:28:58 +0000
Message-ID: <582986.c6703924826@nixpkgs.nixlore.dev>
In-Reply-To: <582986@nixpkgs.nixlore.dev>
References: <582986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582986#issuecomment-6703924826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` as well, but only commit the changes relevant to `boolector` (there are a few others, which we should eventually clean up in a different PR).
