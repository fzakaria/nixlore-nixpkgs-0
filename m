From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mkdocs-glightbox 0.4.0 -> 0.5.2
Date: Fri, 21 Nov 2025 02:47:32 +0000
Message-ID: <457858.c3561096155@nixpkgs.nixlore.dev>
In-Reply-To: <457858@nixpkgs.nixlore.dev>
References: <457858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457858#issuecomment-3561096155
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol, selectoax is now linking against loxbor and modest. Thank you for your work with packaging these. I've verified with nix-tree and ldd that the libraries are used. The loxbor update is required because selectolax used (at the time of opening this PR) a not yet relased version. But now the commit id from the submodules match with the ones packaged in nixpkgs.
