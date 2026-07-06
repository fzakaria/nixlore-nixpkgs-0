From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Mon, 06 Jul 2026 12:06:33 +0000
Message-ID: <537939.c4892574608@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#issuecomment-4892574608
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My motivation is mostly for use in devShells, where adding `coq` to `nativeBuildInputs` will set the `$COQPATH` variable, which causes issues with rocq. Perhaps the solution is more granular derivations, where coqide-server is a completely separate derivation?
