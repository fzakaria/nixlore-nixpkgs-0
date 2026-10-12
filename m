From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] gotosocial: backport 2FA security fix from 0.22.2
Date: Mon, 12 Oct 2026 12:12:54 +0000
Message-ID: <572932.r5490371701@nixpkgs.nixlore.dev>
In-Reply-To: <572932@nixpkgs.nixlore.dev>
References: <572932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572932#pullrequestreview-5490371701
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this backport!

I based my review on the upstream 2FA fix commit here: https://codeberg.org/superseriousbusiness/gotosocial/commit/15c856abd268c66dca2ba2d12d5d6d197436f66d, and what's [in v0.21.3](https://codeberg.org/superseriousbusiness/gotosocial/src/tag/v0.21.3)

This all looks good from the surface. The [release notes for v0.22.2](https://codeberg.org/superseriousbusiness/gotosocial/releases/tag/v0.22.2) (where the security issue was patched) mention some major DB migrations in v0.22.0. I'm guessing these DB migrations are not needed for this kind of auth patch, but it might be worth double checking.

Reviewed-by: blakesmith <blakesmith@users.noreply.github.com>
