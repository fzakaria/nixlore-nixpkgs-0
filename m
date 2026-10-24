From: "aaravrav" <aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Sat, 24 Oct 2026 09:20:08 +0000
Message-ID: <562683.c6382472633@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-6382472633
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably cross off `pango` and `openmp`

now only the following blockers that are in our control remain:
- llvm20: https://github.com/NixOS/nixpkgs/pull/575179
- ~~openshadinglanguage: https://github.com/NixOS/nixpkgs/pull/576221~~
