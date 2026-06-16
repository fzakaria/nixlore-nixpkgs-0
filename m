From: "nikhilmaddirala" <nikhilmaddirala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openclaw: 2026.6.5 -> 2026.6.6
Date: Tue, 16 Jun 2026 00:42:05 +0000
Message-ID: <532096.c4713790319@nixpkgs.nixlore.dev>
In-Reply-To: <532096@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096#issuecomment-4713790319
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisportela My bad, I pushed a follow-up for the `pnpmDepsHash` mismatch reported by your `nixpkgs-review-gha` run, but I ran `nixpkgs-review` locally afterward and it still fails on `aarch64-darwin`, now later during offline pnpm install with `ERR_PNPM_NO_OFFLINE_TARBALL` for `google-auth-library-10.7.0.tgz`.

I'm going to put this PR back in draft mode until I can figure this out. Apologies for the churn.

EDIT: Updated - would you mind running your `nixpkgs-review-gha` again when you get a chance? Thank you!
