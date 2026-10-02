From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 02 Oct 2026 19:06:29 +0000
Message-ID: <564606.c5959516061@nixpkgs.nixlore.dev>
In-Reply-To: <564606@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#issuecomment-5959516061
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was enough to build the VMR for cross, but e.g. `pkgsCross.riscv64.dotnet-sdk_10.packages` is currently broken, which blocks cross-compiling anything with `buildDotnetModule`.  I'll take a look at that next.
