From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages.compiler-rt (x86_64-windows)
Date: Mon, 21 Sep 2026 11:20:30 +0000
Message-ID: <478659.c5759647115@nixpkgs.nixlore.dev>
In-Reply-To: <478659@nixpkgs.nixlore.dev>
References: <478659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478659#issuecomment-5759647115
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so bringing in `buildLlvmPackages.libllvm.dev` and pointing cmake towards it and that seems to have resolved those warnings but it didn't change anything with the actual error at hand so those seem unrelated. I'm assuming it's just an artifact of the way nixpkgs handles the broken up monorepo build but should this be a problem after the rest of this is fixed there's a way to satisfy cmake
