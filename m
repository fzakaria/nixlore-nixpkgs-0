From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Sun, 08 Feb 2026 00:25:19 +0000
Message-ID: <488068.c3865818197@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3865818197
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding `cdxgen.pnpmDeps` works with pnpm 10.28.0 and 10.28.2, but fails with 10.29.1 as the lockfile is not up to date. I cloned it's repo and I can confirm the same thing. It did many changes to the lockfile:
> 1 file changed, 14505 insertions(+), 1594 deletions(-)                                                                                                                                                                                      

I reported this at https://github.com/pnpm/pnpm/issues/10571.
