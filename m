From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 11:56:25 +0000
Message-ID: <448752.c3369006489@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3369006489
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder I was running this on was on `nix (Nix) 2.28.5`.
Also, I now tried Nix 2.31.2 on a local store (i.e. `nix-build -A postgresql_17 --store $(pwd)/tmp --builders ''`), still no success.

Which brings me back to

> Does the store-path still exist?
Can you share, which files in the store-path reference these files specifically? Ideally share the affected files somewhere. Because I'm afraid I don't have a good explanation for this right now.
