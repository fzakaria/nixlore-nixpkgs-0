From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: provide Linux headless browser libraries
Date: Thu, 26 Nov 2026 11:19:06 +0000
Message-ID: <575675.c7190571020@nixpkgs.nixlore.dev>
In-Reply-To: <575675@nixpkgs.nixlore.dev>
References: <575675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575675#issuecomment-7190571020
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#582335 is an alternative to this change. It makes T3 Code use the nixpkgs `chromium` package for previews, HTML rendering and `t3 browser setup`, instead of the downloaded headless browser. Thus the FHS interpreter problem and the 22 missing libraries do not occur, and the wrappers do not need an `LD_LIBRARY_PATH`. Chromium also gets nixpkgs security updates without a new T3 Code release. A NixOS VM test (`t3code.tests.browser`) checks setup and a sandboxed render as a normal user.
