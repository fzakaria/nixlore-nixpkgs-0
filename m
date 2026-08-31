From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: add riscv64-linux support
Date: Mon, 31 Aug 2026 23:07:26 +0000
Message-ID: <557475.c5485975293@nixpkgs.nixlore.dev>
In-Reply-To: <557475@nixpkgs.nixlore.dev>
References: <557475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557475#issuecomment-5485975293
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance we can bootstrap VMR on riscv using upstream dotnet binaries for x86_64 or arm64?  In theory that would avoid the need for us to host binaries.  I guess that would mean emulation, which might be extremely slow if it works at all.

Is there any word from upstream on official builds for riscv?
