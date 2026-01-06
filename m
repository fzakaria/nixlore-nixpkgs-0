From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs nongnu packages: Nonexisting revision
Date: Tue, 06 Jan 2026 19:45:04 +0000
Message-ID: <436534.c3716064629@nixpkgs.nixlore.dev>
In-Reply-To: <436534@nixpkgs.nixlore.dev>
References: <436534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436534#issuecomment-3716064629
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because only that 1 package [uses][1] `fetchFromSavannah` which [uses][2] savannah's cgit snapshot service.  Other `fetchFromSavannah` usage in Nixpkgs has already been [removed][3] (thanks to @normalcea)

[1]: https://github.com/NixOS/nixpkgs/blob/f8ce89e3edbc488a5b17c559ad55f083282420e9/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix#L1769
[2]: https://github.com/NixOS/nixpkgs/blob/f8ce89e3edbc488a5b17c559ad55f083282420e9/pkgs/build-support/fetchsavannah/default.nix#L22
[3]: https://github.com/NixOS/nixpkgs/issues?q=is%3Apr%20state%3Aclosed%20author%3Anormalcea%20fetchFromSavannah
