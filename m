From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghidra: Darwin app bundle fails from /Applications/Nix Apps due to copied ghidraRun symlink
Date: Sun, 25 Oct 2026 20:12:30 +0000
Message-ID: <531872.c6402602339@nixpkgs.nixlore.dev>
In-Reply-To: <531872@nixpkgs.nixlore.dev>
References: <531872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531872#issuecomment-6402602339
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw: does not appear to be an issue anymore. May have been temporary issue with `nix-darwin`? I am using `nix-darwin@57abbd54db8e267474f9154d80bad195462fa081` (~4 days ago, 2026-10-21)

I did try with the `12.2` change request I created -- https://github.com/NixOS/nixpkgs/pull/578183, but I didn't modify anything in the store bundle.
