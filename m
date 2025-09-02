From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Tue, 02 Sep 2025 20:53:43 +0000
Message-ID: <437528.c3246759945@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3246759945
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I vendored `generate-cacerts.pl` in, all the other alternatives proposed by nixpkgs-vet were worse or not applicable. PTAL.
> 
> I think this is fine to do; the super-straightforward way is to make a separate derivation for it, then update both `pkgs/development/compilers/openjdk/generic.nix` and here.
> 
> Say, `pkgs/by-name/ge/generate-cacerts`.

But it's not a package, it's private tooling to get java to accept cacerts into a keystone. I don't think it should be exposed as a general package.
