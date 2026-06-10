From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update treesitter org and org-nvim grammars to maintained fork
Date: Wed, 10 Jun 2026 15:46:06 +0000
Message-ID: <530059.c4671925460@nixpkgs.nixlore.dev>
In-Reply-To: <530059@nixpkgs.nixlore.dev>
References: <530059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530059#issuecomment-4671925460
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Honestly I had considered just outright dropping off the org-nvim grammer in favor of org since they're basically the same source anyway. 🤷🏾‍♀️

Feel free to do that! If for some reason something goes wrong building `helix` (other package I maintain and the reason why I also maintain all of these grammars) you can probably fix it playing with [this overlay](https://github.com/NixOS/nixpkgs/blob/2eda5eb0f1b1d01068d087285da556cdcf8498c0/pkgs/by-name/he/helix/package.nix#L11).

Besides helix the other most important consumer would be neovim I guess, but the grammar is not between its dependencies I see, perhaps people are expected to somehow enable it at runtime setting a variable or something like that, I've no idea how tree-sitter is supposed to work in neovim honestly.
