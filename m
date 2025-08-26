From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shader-slang: fix LLVM build
Date: Tue, 26 Aug 2025 13:59:38 +0000
Message-ID: <436961.c3224298755@nixpkgs.nixlore.dev>
In-Reply-To: <436961@nixpkgs.nixlore.dev>
References: <436961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436961#issuecomment-3224298755
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz yeah actually, as far as I'm aware, Slang pretty much only uses LLVM for [FileCheck](https://llvm.org/docs/CommandGuide/FileCheck.html) in testing. I'm not aware of any uses of LLVM in Slang other than testing (although I could be wrong).

In that case do you think we should maybe just remove LLVM from Slang in Nixpkgs?
