From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.afdko
Date: Sat, 27 Jun 2026 01:18:05 +0000
Message-ID: <535868.c4814513522@nixpkgs.nixlore.dev>
In-Reply-To: <535868@nixpkgs.nixlore.dev>
References: <535868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535868#issuecomment-4814513522
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://learn.microsoft.com/en-us/cpp/code-quality/c6294?view=msvc-170 (msvc++) is the only reference I see to unsatisfied initial conditions on a for loop being a warning, it doesn't call it UB and I can't find any clang warning about it. Patch seems to be slop, unsurprisingly, even if that ends up being a correct fix, the reasoning seems insane.
