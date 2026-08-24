From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 24 Aug 2026 03:36:59 +0000
Message-ID: <513864.c5390417434@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5390417434
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken packages from the report:

- `paperless-ngx.tests.paperless`: nixos test driver is broken on darwin right now: https://github.com/NixOS/nixpkgs/pull/555928
- `python314Packages.pypdfium2.tests.cross`: this actually never worked because it's darwin-to-linux cross path. I have some patches to fix at least some failures on this cross path, but these are irrelevant here.
