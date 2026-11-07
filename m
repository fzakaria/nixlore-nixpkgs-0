From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold-unwrapped: fix darwin install phase and tests
Date: Sat, 07 Nov 2026 00:26:49 +0000
Message-ID: <584202.c6699560645@nixpkgs.nixlore.dev>
In-Reply-To: <584202@nixpkgs.nixlore.dev>
References: <584202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584202#issuecomment-6699560645
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this makes maintaining mold much easier: basically nothing works on macOS :)

P.S. For some reason I completely blanked out on the fact that `.so` (as in ELF) would be completely useless on darwin with its Mach-O anyway.
