From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Thu, 10 Sep 2026 13:29:57 +0000
Message-ID: <557475.c5619478607@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5619478607
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance we can bootstrap VMR on riscv using upstream dotnet binaries for x86_64 or arm64?

I think a good first step for this would be to get `pkgsCross.riscv64.dotnetCorePackages.dotnet_10.vmr.stage0.vmr` building.

Edit:  I'll have a go at it
