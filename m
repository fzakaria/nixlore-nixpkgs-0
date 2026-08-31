From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.16.0 -> 1.17.0
Date: Mon, 31 Aug 2026 23:02:41 +0000
Message-ID: <556585.r5072216538@nixpkgs.nixlore.dev>
In-Reply-To: <556585@nixpkgs.nixlore.dev>
References: <556585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556585#pullrequestreview-5072216538
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

we're far from subject matter experts in this area, but a look through the changelog and the functional parts of the diff (i.e. excluding tests and `third_party/`) doesn't look like there's anything that would cause problems for us. also built `libvpx` and `libvpx.tests` on x86_64-linux, aarch64-linux, and aarch64-darwin just fine.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
