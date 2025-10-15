From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix typo
Date: Wed, 15 Oct 2025 08:54:39 +0000
Message-ID: <451794.c3405297502@nixpkgs.nixlore.dev>
In-Reply-To: <451794@nixpkgs.nixlore.dev>
References: <451794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451794#issuecomment-3405297502
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are othe inter peters in the codebase, fyi

```console
$ rg -i interpeter
doc/doc-support/python-interpreter-table.nix
64:  | Package | Aliases | Interpeter |

pkgs/development/haskell-modules/hackage-packages.nix
294680:      description = "A DSL to describe common shell operations and interpeters for running them locally and remotely";

pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
33:            # remove ${pname}-${version}-${python-interpeter}-nspkg.pth
```
