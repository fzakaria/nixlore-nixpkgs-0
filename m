From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Tue, 14 Apr 2026 17:00:54 +0000
Message-ID: <507531.c4245727266@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4245727266
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Be careful when fixing the build by disabling the tests. After doing so my default fish shell no longer launched so I could no longer start terminals leaving my system in a crippled state. I had to launch a zsh shell through vscode to rollback.

This is how I got here too! I had to get a terminal through intellij that was bash because I had *also* done the "fish shell hack" that fires up fish shell from zsh, because I couldn't get it to be my default shell! I ended up switching to homebrew's fish shell.

A friend solved the issue a different way: https://github.com/billimek/dotfiles/commit/eed207e535ec8d923ab7ccdec5d10972fe77d800

Just forcing the build to happen locally, so that it guarantees a signed binary.
