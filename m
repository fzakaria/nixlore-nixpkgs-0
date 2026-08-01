From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.15.22 -> 0.16.0
Date: Sat, 01 Aug 2026 06:04:05 +0000
Message-ID: <545026.c5150104942@nixpkgs.nixlore.dev>
In-Reply-To: <545026@nixpkgs.nixlore.dev>
References: <545026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545026#issuecomment-5150104942
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this update broke `python3Packages.datamodel-code-generator` (and several hundred jobs depending on it transitively).
https://hydra.nixos.org/build/340027568/nixlog/1
Maintainers: @Tochiaha
