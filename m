From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Tue, 25 Aug 2026 00:48:47 +0000
Message-ID: <513864.c5403487295@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5403487295
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes in the latest push:
- folded lots of single-use variables from `let` scope inline where they are used;
- fixed `READELF` incorrectly pointing to darwin toolchain in darwin -> linux cross scenario. (With this + a few patches in dependencies that were also not ready for darwin -> linux cross path, I was able to build `python314Packages.pypdfium2.tests.cross` on darwin.)
