From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftc: move NixCC flags implementation to its own file
Date: Sun, 22 Nov 2026 14:25:29 +0000
Message-ID: <591734.c7080533803@nixpkgs.nixlore.dev>
In-Reply-To: <591734@nixpkgs.nixlore.dev>
References: <591734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591734#issuecomment-7080533803
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure how much it matters but `NixCC.h` isn't self-contained anymore (`llvm/TargetParser/Host.h` and `llvm/TargetParser/Triple.h` dropped while `isWrappedCompilerTarget` uses `llvm::Triple` and `llvm::sys::getDefaultTargetTriple()`)

Fixed. I’ll merge once my builds complete.
