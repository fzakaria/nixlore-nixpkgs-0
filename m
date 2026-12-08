From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvmPackages_23.compiler-rt
Date: Tue, 08 Dec 2026 17:14:06 +0000
Message-ID: <599492.c7524783899@nixpkgs.nixlore.dev>
In-Reply-To: <599492@nixpkgs.nixlore.dev>
References: <599492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599492#issuecomment-7524783899
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have not tested, but i belieeeeeeeve this is because compiler-rt is using syntax not accepted by gas, but which is accepted by llvm's assembler. you might be able to work around this by overlaying compiler-rt to use an llvm stdenv.
