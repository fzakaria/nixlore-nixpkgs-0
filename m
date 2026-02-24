From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.*: fix build with Darwin sandbox enabled
Date: Tue, 24 Feb 2026 11:48:31 +0000
Message-ID: <493203.c3951173921@nixpkgs.nixlore.dev>
In-Reply-To: <493203@nixpkgs.nixlore.dev>
References: <493203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493203#issuecomment-3951173921
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be able to verify with `nix-build -A haskellPackages.foo --check --option sandbox false`
For detecting these in the first place I did an inconsequential change to generic-builder and re-built `maintained`
