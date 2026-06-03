From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] libgcrypt: 1.11.2 -> 1.12.2
Date: Wed, 03 Jun 2026 14:27:20 +0000
Message-ID: <527415.r4419495662@nixpkgs.nixlore.dev>
In-Reply-To: <527415@nixpkgs.nixlore.dev>
References: <527415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527415#pullrequestreview-4419495662
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `libgcrypt` and `libgcrypt.passthru.tests` on x86_64-linux, everything seems fine. The 1.12 update is ABI/API compatible according to upstream, and the diffs seem to match that, so this should be good.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
