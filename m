From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server: error "ABIs don't match!" in neovim
Date: Sun, 01 Feb 2026 13:27:02 +0000
Message-ID: <485668.c3831045945@nixpkgs.nixlore.dev>
In-Reply-To: <485668@nixpkgs.nixlore.dev>
References: <485668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485668#issuecomment-3831045945
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, thank you. Just weird that it worked before.
I removed the globally installed hls, and made a `shellFor` shell with haskell-language-server installed there, and now it works. Also used `pkgs.haskell.packages.ghc912` instead of `pkgs.haskellPackages`. Works now, thanks!
