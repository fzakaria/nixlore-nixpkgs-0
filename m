From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn: 1.43 -> 1.44
Date: Fri, 26 Jun 2026 02:13:37 +0000
Message-ID: <532509.r4576270472@nixpkgs.nixlore.dev>
In-Reply-To: <532509@nixpkgs.nixlore.dev>
References: <532509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532509#pullrequestreview-4576270472
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes CVE-2026-57053, closes #534935.
changelog: https://codeberg.org/libidn/libidn/src/tag/v1.44/NEWS
diff: https://codeberg.org/libidn/libidn/compare/v1.43...v1.44

changelog and diffs look fine. built `libidn` and a few assorted revdeps on x86_64-linux and nothing seems to have broken.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
