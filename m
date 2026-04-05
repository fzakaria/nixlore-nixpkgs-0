From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-cli: 2026.2.0 -> 2026.3.0
Date: Sun, 05 Apr 2026 01:14:01 +0000
Message-ID: <506777.c4188044531@nixpkgs.nixlore.dev>
In-Reply-To: <506777@nixpkgs.nixlore.dev>
References: <506777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506777#issuecomment-4188044531
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The `postPatch` lockfile adjustment is intended as a temporary workaround until upstream corrects the lockfile in a follow-up release.
> 
> Is there an upstream issue? Or even a patch that we could use with `fetchpatch`?

I didn't find a standalone upstream issue, but there is an upstream draft PR that mentions this same stale `@napi-rs/cli` lockfile mismatch, although it is not specifically a PR for this issue. It is part of a larger Angular/Storybook update: https://github.com/bitwarden/clients/pull/19725, and they're downgrading it instead of upgrading it, not sure why.
