From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: enable split sections on darwin
Date: Wed, 25 Mar 2026 14:41:48 +0000
Message-ID: <503187.c4127154892@nixpkgs.nixlore.dev>
In-Reply-To: <503187@nixpkgs.nixlore.dev>
References: <503187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503187#issuecomment-4127154892
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no difference in code size because the option is not really supported on Darwin right now https://gitlab.haskell.org/ghc/ghc/-/issues/24962 


Also see https://gitlab.haskell.org/ghc/ghc/-/merge_requests/12834
