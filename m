From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 22:06:26 +0000
Message-ID: <513864.c5388723634@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5388723634
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This push addresses the `_LIBCPP_HARDENING_MODE` warning (not just warning, chromium build system was disabling our `FAST` mode), and also restores the `-ffp-contract=off` fix for GCC builds (with a patch instead of `CPPFLAGS` like before, so we know when they change the relevant file).
