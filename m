From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizip: install missing `ints.h` header
Date: Fri, 27 Feb 2026 07:31:37 +0000
Message-ID: <492959.c3971309292@nixpkgs.nixlore.dev>
In-Reply-To: <492959@nixpkgs.nixlore.dev>
References: <492959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492959#issuecomment-3971309292
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, the patch could also be fetchpatched from [madler/zlib@cb14dc9](https://github.com/madler/zlib/commit/cb14dc9ade3759352417a300e6c2ed73268f1d97), assuming `develop` is sufficiently stable.

Switched this PR to use `fetchpatch`.
