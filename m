From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.12.6 -> 1.12.7
Date: Sun, 27 Sep 2026 16:15:52 +0000
Message-ID: <558538.r5331101839@nixpkgs.nixlore.dev>
In-Reply-To: <558538@nixpkgs.nixlore.dev>
References: <558538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558538#pullrequestreview-5331101839
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable to us. read through the changelog and took a quick look through the diff, and we don't see anything liable to cause breakage or needing adjustments in the derivation. also built `imlib2`, `imlib2Full`, `imlib2-nox`, and whatever evaled of `imlib2.tests` on all three platforms (`enlightenment` evals on no platforms, and `fluxbox` and `openbox` are unsupported on darwin).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
