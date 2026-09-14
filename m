From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/command-not-found: provide proper context to `dbPath`
Date: Mon, 14 Sep 2026 22:46:10 +0000
Message-ID: <547630.c5671836485@nixpkgs.nixlore.dev>
In-Reply-To: <547630@nixpkgs.nixlore.dev>
References: <547630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547630#issuecomment-5671836485
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm encountering this warn after switch nixpkgs's flake url from github to channel tarball: https://discourse.nixos.org/t/psa-use-nixos-org-tarballs-for-your-flake-inputs/79950 as it would enable `programs.command-not-found`.
Related: https://github.com/DeterminateSystems/nix-src/pull/56 #485682 https://github.com/nix-community/home-manager/issues/7935
