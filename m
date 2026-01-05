From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: 1.15.5 -> 1.16.3
Date: Mon, 05 Jan 2026 08:39:17 +0000
Message-ID: <465441.c3709439476@nixpkgs.nixlore.dev>
In-Reply-To: <465441@nixpkgs.nixlore.dev>
References: <465441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465441#issuecomment-3709439476
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love to see this merged. `qdrant 1.15.5` fails to build with gcc15 due to missing `#include <cstdint>` in rocksdb headers. This update to 1.16.3 fixes the build. Thanks!
