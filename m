From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_18.compiler-rt: fix Darwin build
Date: Sat, 30 May 2026 10:01:46 +0000
Message-ID: <523142.c4582483968@nixpkgs.nixlore.dev>
In-Reply-To: <523142@nixpkgs.nixlore.dev>
References: <523142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523142#issuecomment-4582483968
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on `x86_64-darwin` (`nix-build -A llvmPackages_18.compiler-rt`) — full compile and install complete, producing `compiler-rt-libc-18.1.8`. The only build output was `-Wdeprecated-declarations` warnings for deprecated `OSAtomic*` / `os_trace` Apple SDK APIs; no errors. Confirms the Darwin build fix.

Disclosure: build verification performed with an AI agent (Claude Code, claude-opus-4-8) on x86_64-darwin; results reviewed by me.
