From: "AlxWrtl" <AlxWrtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tree-sitter-grammars: on darwin only one grammar can be loaded per process (bare `parser` install name)
Date: Fri, 07 Aug 2026 17:55:44 +0000
Message-ID: <550254.c5220372623@nixpkgs.nixlore.dev>
In-Reply-To: <550254@nixpkgs.nixlore.dev>
References: <550254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550254#issuecomment-5220372623
X-GitHub-Login: AlxWrtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-reference: the build failure that currently blocks these packages entirely is #550253 (`pythonMetadataCheckPhase` pname/distribution-name mismatch). That one must be worked around before this runtime issue is reachable.
