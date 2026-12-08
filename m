From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendula: init at 1.0.0
Date: Tue, 08 Dec 2026 13:03:10 +0000
Message-ID: <593849.r6241104524@nixpkgs.nixlore.dev>
In-Reply-To: <593849@nixpkgs.nixlore.dev>
References: <593849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593849#pullrequestreview-6241104524
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds here on x86_64-linux with default features, the 458 unit tests pass, and the binary links the nixpkgs sqlite. Thanks.

- Nit: man pages end up twice (`share/man/*.1.gz` and `share/man/man1/`), and `share/completions/` duplicates what `installShellCompletion` installed. Same in himalaya. Remove the leftovers if the extra shells aren't wanted.
- Same two questions as on #593850: the Windows sqlite override (better in the sqlite derivation?) and the `__darwinAllowLocalNetworking` comment vs `--bins`.
