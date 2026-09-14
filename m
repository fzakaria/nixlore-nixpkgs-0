From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 14 Sep 2026 13:17:06 +0000
Message-ID: <557475.c5664583502@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5664583502
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/master...corngood:dotnet-riscv

This is my WIP attempt to get cross compilation working.  It's taking longer than I expected, so I thought I'd share it.  I believe it's currently failing because the nixpkgs clang wrapper doesn't support multi-targeting / syroot in a way that the cmake projects expect.
