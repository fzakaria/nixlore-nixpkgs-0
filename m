From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 20 Jul 2026 03:05:39 +0000
Message-ID: <513864.c5018383243@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5018383243
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. Changes included since previous version:
- `stump` [updated](https://github.com/NixOS/nixpkgs/pull/513864/commits/da2516b83ebb8e83f37485eccb75e19d7df9f0f3) to use the new derivation;
- added `patchShebang` to fix darwin failure in sandbox due to `/usr/bin/env` used.
