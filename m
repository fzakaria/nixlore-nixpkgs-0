From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpio-utils: Build failure
Date: Thu, 27 Nov 2025 02:59:56 +0000
Message-ID: <437404.c3584017833@nixpkgs.nixlore.dev>
In-Reply-To: <437404@nixpkgs.nixlore.dev>
References: <437404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437404#issuecomment-3584017833
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing the new `--eval=undefine modules` flag. Now, I get a different error [(full build log)](https://gist.githubusercontent.com/Majiir/09b5b475aa1ce3821a798fca327a681c/raw/0fb7cf3b10717fa593f185f0b96044ce8a889bb6/gistfile0.txt):

```
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find Scrt1.o: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find crti.o: No such file or directory
/nix/store/dc9vaz50jg7mibk9xvqw5dqv89cxzla3-binutils-2.44/bin/ld: cannot find -lgcc_s: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [Makefile:49: lsgpio] Error 1
```
