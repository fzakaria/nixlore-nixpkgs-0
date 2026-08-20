From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Thu, 20 Aug 2026 08:58:07 +0000
Message-ID: <513864.c5353691113@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5353691113
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would seem reasonable to me to limit this to the regular (non-V8) build, unless there's already a package in nixpkgs that actually uses pdfium's JavaScript/XFA features ?

The pypdfium2 wheels we build and release to PyPI only use regular pdfium builds.
I have no intentions to release V8-enabled wheels.

Otherwise, yeah, building only the V8 flavor (if you actually need it) might also work.
