From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSourcehut: expose tag in derivation attrs
Date: Wed, 17 Jun 2026 05:46:27 +0000
Message-ID: <532537.c4726463848@nixpkgs.nixlore.dev>
In-Reply-To: <532537@nixpkgs.nixlore.dev>
References: <532537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532537#issuecomment-4726463848
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by:
```
$ nix repl -f .
nix-repl> fennel-ls.src.tag
null # expected null because fennel uses rev = version
nix-repl> fennel-ls.src.rev
"0.2.3"
nix-repl> hare.src.tag
"0.26.0.1" # previously this would've errorred
```
