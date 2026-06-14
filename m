From: "Quipyowert2" <Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: 2.18.3 -> 2.21.0
Date: Sun, 14 Jun 2026 22:27:17 +0000
Message-ID: <531250.c4703272910@nixpkgs.nixlore.dev>
In-Reply-To: <531250@nixpkgs.nixlore.dev>
References: <531250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531250#issuecomment-4703272910
X-GitHub-Login: Quipyowert2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I didn't see that you already updated this when I was making my PR. I'll close this.

~~The goal was to update Cppcheck. I assumed that nix-build wasn't working when it immediately returned the nix store path, but if building without CMake as a dependency works, I guess that change isn't necessary.~~

~~Sorry. I'll undo the CMake changes since the Make build system works fine.~~

~~P.S. What does `--check` do? I couldn't find it in the nix-build manpage, but if I try it, I get the following:~~
```
this derivation will be built:
  /nix/store/pm53zk3aad5gjihlpz06mb6gmz5qbjw2-cppcheck-2.21.0.drv
error: some outputs of '/nix/store/pm53zk3aad5gjihlpz06mb6gmz5qbjw2-cppcheck-2.21.0.drv' are not valid, so checking is not possible
```

~~Install is still failing with an error that cppcheck.1 cannot be found.~~
