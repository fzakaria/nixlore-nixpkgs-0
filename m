From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Mon, 21 Sep 2026 11:21:46 +0000
Message-ID: <478659.c5759660953@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5759660953
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now after talking to some llvm people the issue most likely is that clang isn't finding the msvc sysroot and so I'm going to try investigating that when i get a chance.
