From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Wed, 03 Jun 2026 11:49:06 +0000
Message-ID: <525323.c4611988732@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4611988732
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl thanks for pointing that out. I'll let the person in charge of the dune release know so that we can triage and possibly fix if it is a regression.

FTR the release checklist is here, we will investigate https://github.com/ocaml/dune/issues/14620

> Keeping around an old version of dune is easy. What is less easy is to use it at the relevant places. Any idea on how to achieve this?

Depending on the kind of breakage, if its just mkCoqDerivation that needs to use the older Dune, then that should be easy to hookup. mkRocqDerivation would then use the latest dune.
