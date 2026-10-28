From: "kanru" <kanru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mingw_w64*: build winpthreads with mingw_w64_headers
Date: Wed, 28 Oct 2026 01:05:15 +0000
Message-ID: <579210.c6457873290@nixpkgs.nixlore.dev>
In-Reply-To: <579210@nixpkgs.nixlore.dev>
References: <579210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579210#issuecomment-6457873290
X-GitHub-Login: kanru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pr doesn't really fix the issue, it still runs into the issue when cross compiling for `mingw-ucrt-x86_64-llvm` & `mingw-ucrt-aarch64`.

ah, yes. I swear when I tested it it worked but maybe I only tested the gcc variant.

For llvm based toolchain, the issue is likely https://github.com/NixOS/nixpkgs/issues/573471 and PR https://github.com/NixOS/nixpkgs/pull/573638

Though, the above fix may depend on https://github.com/NixOS/nixpkgs/pull/539430 and https://github.com/NixOS/nixpkgs/issues/506348
