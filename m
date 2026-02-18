From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPnpmDeps: fetcherVersion 3 hash is not consistent on github actions runners
Date: Wed, 18 Feb 2026 11:59:42 +0000
Message-ID: <484013.c3920422648@nixpkgs.nixlore.dev>
In-Reply-To: <484013@nixpkgs.nixlore.dev>
References: <484013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484013#issuecomment-3920422648
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Thanks for letting me know. I still haven't had the time, but if I do I'll be happy to look into it.

---

The fix for this issue has been released in 10.29.0 a few weeks ago.
https://github.com/pnpm/pnpm/compare/v10.28.2...v10.29.0

Will be fixed in nixpkgs once https://github.com/NixOS/nixpkgs/pull/488068 is merged.
