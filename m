From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchVsixFromVscodeMarketplace` hash instability
Date: Tue, 27 Jan 2026 23:08:03 +0000
Message-ID: <484547.c3808008388@nixpkgs.nixlore.dev>
In-Reply-To: <484547@nixpkgs.nixlore.dev>
References: <484547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484547#issuecomment-3808008388
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issues have been reported before, most likely due to the use of unreliable download links. `elijah-potter.harper` is an architecture-related extension package, and `bin/harper-ls` is an ELF file. The VS Code Marketplace determines the platform based on the request environment, which may be inaccurate, and multiple platforms will not use the same hash. Since their code is not properly written, it's uncertain whether `fetchVsixFromVscodeMarketplace` has any issues.
