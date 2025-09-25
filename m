From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: celeste-classic
Date: Thu, 25 Sep 2025 21:58:27 +0000
Message-ID: <446150.c3336069062@nixpkgs.nixlore.dev>
In-Reply-To: <446150@nixpkgs.nixlore.dev>
References: <446150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446150#issuecomment-3336069062
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not even really a build failure, that's a download error.
Downloads fine in a browser, so you can download it that way and use `nix-prefetch-url` with applicable args to add it to the store.

Likely that site has some measures in place to prevent downloading files via scripts like this.
