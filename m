From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Thu, 05 Feb 2026 22:18:25 +0000
Message-ID: <484653.c3856600567@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-3856600567
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think i get what you mean now

so you were saying for libraries, whether the references to ocaml compilers is in the closure or not doesn’t really matter because of the fact that the library output would be useless without the compiler that the library got compiled in the consuming environment? and to use those libraries the compiler would be pulled in anyways?

for the most part i agree but what if later on we decide to port oxcaml (or other variants) in nixpkgs? i think ocaml say 5.3 outputs should be compatible with oxcaml 5.3, and to use those libraries in oxcaml, ocaml compiler closure probably isn’t necessary
