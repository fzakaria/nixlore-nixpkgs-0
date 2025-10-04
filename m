From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Sat, 04 Oct 2025 15:24:48 +0000
Message-ID: <443183.c3368349551@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3368349551
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one package on the latest version, then everytime `wasm-bindgen-cli` is updated to the next latest there needs to be a check if any nix package has been pushed with that latest version,at which point the "latest" is updated and a `wasm-bindgen` package with the version being used is left in tree, until that package updates to the latest?

I don't really understand this.  What I mean is that we can add should versions of wasm-bindgen-cli when we're updating or adding a package that needs that new version.
