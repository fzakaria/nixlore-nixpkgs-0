From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_22: 22.1.0-rc3 -> 22.1.2
Date: Sun, 01 Mar 2026 09:29:21 +0000
Message-ID: <493742.c3979571687@nixpkgs.nixlore.dev>
In-Reply-To: <493742@nixpkgs.nixlore.dev>
References: <493742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493742#issuecomment-3979571687
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy would you want to backport 22 to 25.11 as well after this? I did a quick attempt in #494615 (including this PR) and that successfully built `llvmPackages_22.clang` for me. But having no LLVM packaging experience I'm not sure if there are any other commits we'd need to backport from unstable.
