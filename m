From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlivePackages.minted: Cannot build LaTeX pdf
Date: Thu, 30 Jul 2026 13:13:27 +0000
Message-ID: <542483.c5131276036@nixpkgs.nixlore.dev>
In-Reply-To: <542483@nixpkgs.nixlore.dev>
References: <542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542483#issuecomment-5131276036
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's annoying. We would probably need an updated `pkgs/tools/typesetting/tex/texlive/tlpdb.nix` and make sure that `minted` is updated to at least version 3.8.0 as per https://github.com/gpoore/minted/issues/463#issuecomment-4006271748
