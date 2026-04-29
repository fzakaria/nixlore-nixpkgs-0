From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser aarch64 linux
Date: Wed, 29 Apr 2026 18:36:36 +0000
Message-ID: <491286.c4346499226@nixpkgs.nixlore.dev>
In-Reply-To: <491286@nixpkgs.nixlore.dev>
References: <491286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491286#issuecomment-4346499226
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@affhp At least as of the latest alpha, that code in the top comment is out of date. The font specification is still at `fonts/fonts.conf`, so you can remove that particular `replaceStrings`. Instead, you have to replace `TorBrowser/Data/Tor/torrc-defaults` with `TorBrowser/Tor/torrc-defaults`. I have a Nixpkgs branch that I use to test the alphas where you can see the full package definition, though I can't actually test the binaries on aarch64-linux: https://github.com/whispersofthedawn/nixpkgs/blob/p/tor-mullvad-browser-16.0/pkgs/by-name/to/tor-browser/package.nix
