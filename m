From: "AlxWrtl" <AlxWrtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tree-sitter-grammars: all packages fail pythonMetadataCheckPhase (pname/distribution name mismatch)
Date: Fri, 07 Aug 2026 17:55:43 +0000
Message-ID: <550253.c5220372443@nixpkgs.nixlore.dev>
In-Reply-To: <550253@nixpkgs.nixlore.dev>
References: <550253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550253#issuecomment-5220372443
X-GitHub-Login: AlxWrtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-reference: the darwin runtime problem in the same package set is #550254 (all grammar bindings share the bare dyld install name `parser`, so only one grammar loads per process). The two are independent — fixing this build failure alone still leaves the package set unusable for multi-language consumers on darwin.
