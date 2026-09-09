From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Wed, 09 Sep 2026 14:53:01 +0000
Message-ID: <541797.c5603903885@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5603903885
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is a bug, but it is indeed the case that all `coqPackages` / `rocqPackages` versions contain an attribute called `coqPackages` / `rocqPackages` and that the contents of this attribute are not filtered, contrary to the main attribute set. It would seem that this is not new from this PR and was already the case before (e.g., we could observe it before with `coqPackages_9_2.coqPackages.coq-lsp`, to take the same package as an example).
