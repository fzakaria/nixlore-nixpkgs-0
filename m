From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Sat, 04 Oct 2025 13:47:16 +0000
Message-ID: <443183.c3368266924@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3368266924
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it sounds like a workflow that only updates wasm-bindgen if its used in nixpkgs would look something like this:

one package on the latest version, then everytime `wasm-bindgen-cli` is updated to the next latest there needs to be a check if any nix package has been pushed with that latest version,at which point the "latest" is updated and a `wasm-bindgen` package with the version being used is left in tree, until that package updates to the latest?

mostly I'm using wasm-bindgen in a dev environment rather than packages, so I am overall unfamiliar with how such a process could work with nixpkgs, but sounds reasonable if there is a way to do that check
