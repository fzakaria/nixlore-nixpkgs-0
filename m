From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Thu, 05 Feb 2026 09:37:42 +0000
Message-ID: <484653.c3852296488@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-3852296488
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some packages (or should i say almost all ocaml packages) refer to stdlib which is bundled into the compiler itself, so the entire thing got pulled in

we could multi output to the ocaml compiler itself and all dune built packages, i.e. splitting `"lib"` `"bin"`, `"man"`, etc.
