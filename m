From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql_17 (without sandbox)
Date: Sun, 05 Oct 2025 14:12:04 +0000
Message-ID: <448752.c3369086188@nixpkgs.nixlore.dev>
In-Reply-To: <448752@nixpkgs.nixlore.dev>
References: <448752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448752#issuecomment-3369086188
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The builder I was running this on was on `nix (Nix) 2.28.5`. Also, I now tried Nix 2.31.2 on a local store (i.e. `nix-build -A postgresql_17 --store $(pwd)/tmp --builders ''`), still no success.
> 
> Which brings me back to
> 
> > Does the store-path still exist?
> > Can you share, which files in the store-path reference these files specifically? Ideally share the affected files somewhere. Because I'm afraid I don't have a good explanation for this right now.

nix 2.29.2 works, 2.30.3 not
