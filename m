From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm: unbreak flang flags and add GPU OpenMP offloading
Date: Fri, 18 Sep 2026 13:23:14 +0000
Message-ID: <564489.c5730620740@nixpkgs.nixlore.dev>
In-Reply-To: <564489@nixpkgs.nixlore.dev>
References: <564489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564489#issuecomment-5730620740
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know a lot about the actual meat of this PR, but a comment because of my recent work on `llvmPackages`: it would be good to initialize `offload` with `strictDeps` and `__structuredAttrs` enabled. I'm a bit miffed that `nixpkgs-vet` didn't catch it, it generally should not be allowed to add a new package without both of those enabled.
