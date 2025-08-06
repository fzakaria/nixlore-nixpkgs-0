From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootVisionFive2: Remove overrideAttrs from opensbi
Date: Wed, 06 Aug 2025 11:29:08 +0000
Message-ID: <431413.c3159775083@nixpkgs.nixlore.dev>
In-Reply-To: <431413@nixpkgs.nixlore.dev>
References: <431413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431413#issuecomment-3159775083
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I edited in a link into the earlier comment. See: [riscv-software-src/opensbi@f3dfa64](https://github.com/riscv-software-src/opensbi/commit/f3dfa6488fcd39ce96d14294a2bacf7b7a152288)

The commit https://github.com/riscv-software-src/opensbi/commit/76d7e9b8ee72c226cd8424d5483827bcf4c792fa linked there is more interesting. So the Makefile requires a PIE capable linker, and that was included in 1.5. 

It seems your earlier comment "Non-PIE-capable toolchains are no longer supported by OpenSBI" is true as of 1.5. So I agree that then also setting FW_TEXT_START does not make sense and can go.
