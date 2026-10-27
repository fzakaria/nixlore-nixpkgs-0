From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.mingw_w64*: build winpthreads with mingw_w64_headers
Date: Tue, 27 Oct 2026 18:40:43 +0000
Message-ID: <579210.r5672482123@nixpkgs.nixlore.dev>
In-Reply-To: <579210@nixpkgs.nixlore.dev>
References: <579210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579210#pullrequestreview-5672482123
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This pr doesn't really fix the issue, it still runs into the issue when cross compiling for `mingw-ucrt-x86_64-llvm` & `mingw-ucrt-aarch64`.
