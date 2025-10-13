From: "flokain" <flokain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: terraform-docs
Date: Mon, 13 Oct 2025 14:19:47 +0000
Message-ID: <445124.c3397735887@nixpkgs.nixlore.dev>
In-Reply-To: <445124@nixpkgs.nixlore.dev>
References: <445124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445124#issuecomment-3397735887
X-GitHub-Login: flokain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fails with me when installing it via devbox:

`nix --extra-experimental-features ca-derivations --option experimental-features 'nix-command flakes fetch-closure' build --impure --no-link 'github:NixOS/nixpkgs/f4b140d5b253f5e2a1ff4e5506edbf8267724bde#terraform-docs'`
