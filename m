From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Mon, 20 Jul 2026 14:36:01 +0000
Message-ID: <541797.c5023459062@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5023459062
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end, I separated the definitions of `coqPackages` (< 9) and `rocqPackages` (>= 9) and `rocqPackages` has a `coq` derivation that exports the compat binaries. But it currently doesn't work for every package (e.g., sometimes libraries are not always found, in particular in the case of Dune packages, but it looks like issues might be more diverse than this...).
