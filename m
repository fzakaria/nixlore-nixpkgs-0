From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owi, ocamlPackages.smtml: add combined updateScript
Date: Tue, 17 Feb 2026 14:09:20 +0000
Message-ID: <491398.c3914903651@nixpkgs.nixlore.dev>
In-Reply-To: <491398@nixpkgs.nixlore.dev>
References: <491398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491398#issuecomment-3914903651
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
owi> File "src/dune", line 155, characters 2-7:
owi> 155 |   symex
owi>         ^^^^^
owi> Error: Library "symex" not found.
owi> -> required by library "owi" in _build/default/src
owi> -> required by executable owi in src/bin/dune:4
owi> -> required by _build/default/src/bin/owi.exe
owi> -> required by _build/install/default/bin/owi
owi> -> required by _build/default/owi.install
owi> -> required by alias install
```
