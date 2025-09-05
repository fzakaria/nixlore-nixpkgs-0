From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 22:00:05 +0000
Message-ID: <440279.c3259863094@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3259863094
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! I haven't yet developed a good intuition for how the different build system packages interact. Sometimes packages like clang are called directly into a derivation and sometimes they are linked indirectly like buildPackages.llvmPackages.clang. That seems to call them with a different context that I don't yet understand (where is this stuff defined?) 
I suspect inconsistencies might be introduced this way.
I'll try to find a minimal repro set.
