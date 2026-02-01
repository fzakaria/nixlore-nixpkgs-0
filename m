From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: error "ABIs don't match!" in neovim
Date: Sun, 01 Feb 2026 09:16:56 +0000
Message-ID: <485668.c3830690524@nixpkgs.nixlore.dev>
In-Reply-To: <485668@nixpkgs.nixlore.dev>
References: <485668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485668#issuecomment-3830690524
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the problem comes from the ghc.llvmPackages.llvm line. You are installing a compiler which is incompatible with the hls you picked.

Also have a look at the nixpkgs manual section about hls if you haven't.
