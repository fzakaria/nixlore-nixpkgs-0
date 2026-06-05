From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: add support for __structuredAttrs = true
Date: Fri, 05 Jun 2026 22:39:16 +0000
Message-ID: <528517.c4636130494@nixpkgs.nixlore.dev>
In-Reply-To: <528517@nixpkgs.nixlore.dev>
References: <528517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528517#issuecomment-4636130494
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that the tests pass for `pnpm_{9,10,11,10_29_2}`. They don't work with `pnpm_8`, but that's because the lockfile version is 9.0. This is not relevant, though, because the tests use `pnpm`, which currently is an alias for `pnpm_11`.

I'm happy with this PR as-is. If you have any further feedback/questions, let me know!
