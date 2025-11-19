From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: drop reference to rustc
Date: Wed, 19 Nov 2025 13:35:03 +0000
Message-ID: <462712.c3552748614@nixpkgs.nixlore.dev>
In-Reply-To: <462712@nixpkgs.nixlore.dev>
References: <462712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462712#issuecomment-3552748614
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closure sizes:
Before: 1.9 GiB
After: 199.5 MiB on x86_64 and 208.3 MiB on aarch64

Nixos tests pass locally and in hydra.  Checked the output of `strings` and it looks fine.  Server seems to run fine in prod.

I don't really like patching the source in a way that won't be upstreamed, but this patch is small enough.  If it turns out to be annoying to maintain across version bumps, we can switch to the approach in #462394.
