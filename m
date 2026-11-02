From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tranquil-pds: use system zstd
Date: Mon, 02 Nov 2026 20:51:42 +0000
Message-ID: <582391.r5743154073@nixpkgs.nixlore.dev>
In-Reply-To: <582391@nixpkgs.nixlore.dev>
References: <582391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582391#pullrequestreview-5743154073
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Tested on x86_64-linux.
Unfortunately can't test `nixosTests.tranquil-pds` because Linux 6.18 doesn't build on staging-next (yet?), but that's unrelated to this PR.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
