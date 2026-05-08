From: "koalagang" <koalagang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.arxiv
Date: Fri, 08 May 2026 22:31:56 +0000
Message-ID: <516190.c4410339595@nixpkgs.nixlore.dev>
In-Reply-To: <516190@nixpkgs.nixlore.dev>
References: <516190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516190#issuecomment-4410339595
X-GitHub-Login: koalagang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@handdara Thanks for the suggestion. I ended up using `programs.papis.package = inputs.papis.packages.${pkgs.system}.papis;` in home-manager.
