From: "MatusGasparik" <MatusGasparik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen: 4.13.9 -> 4.16.4
Date: Mon, 13 Jul 2026 08:32:11 +0000
Message-ID: <539725.c4955986728@nixpkgs.nixlore.dev>
In-Reply-To: <539725@nixpkgs.nixlore.dev>
References: <539725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539725#issuecomment-4955986728
X-GitHub-Login: MatusGasparik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I second this — the current 4.13.9 fails to build against CPython ≥ 3.14.5 / 3.13.14, which restored quoting of argparse choices (python/cpython#144983) and breaks commitizen's `test_invalid_command` golden-file test.
