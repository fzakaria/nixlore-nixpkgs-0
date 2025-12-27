From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] bazel_7: fix build with gcc 15
Date: Sat, 27 Dec 2025 21:54:53 +0000
Message-ID: <474568.c3694248973@nixpkgs.nixlore.dev>
In-Reply-To: <474568@nixpkgs.nixlore.dev>
References: <474568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474568#issuecomment-3694248973
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is really trivial.  (I would've probably done it by `sed '1i#include <cstdint>' -i some/files` instead of upstream patch.)
