From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 4.4.3 -> 4.4.4
Date: Thu, 08 Oct 2026 12:26:13 +0000
Message-ID: <569563.r5456518408@nixpkgs.nixlore.dev>
In-Reply-To: <569563@nixpkgs.nixlore.dev>
References: <569563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569563#pullrequestreview-5456518408
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems fine to me. read through the upstream commits, where everything seems to make sense. built a collection of cmake-using packages (which don't have closures that are *too* big) on x86_64-linux: `openapv`, `doxygen`, `zstd`, `json_c`, `sl`, `cjson`, `minizip-ng`, `libzip`, `brotli`, `imath`. also looked around on the internet, and i don't see any reports of major regressions in this release or anything of the sort, so i think this should be good. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
