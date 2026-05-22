From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.0.18 -> 1.0.19
Date: Fri, 22 May 2026 18:52:46 +0000
Message-ID: <522120.r4348190299@nixpkgs.nixlore.dev>
In-Reply-To: <522120@nixpkgs.nixlore.dev>
References: <522120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522120#pullrequestreview-4348190299
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Release: https://github.com/strukturag/libde265/releases/tag/v1.0.19
Diff: https://github.com/strukturag/libde265/compare/v1.0.18...v1.0.19

Fixes CVE-2026-45382 (GHSA-hwhx-x2mq-ccr9) and CVE-2026-45383 (GHSA-wg9q-ppqw-6q38).

Diff looks good, and built `libde265` and `libde265.passthru.tests` on x86_64-linux and aarch64-linux just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
