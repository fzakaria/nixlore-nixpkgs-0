From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.138.1 -> 1.140.1
Date: Tue, 02 Sep 2025 19:15:24 +0000
Message-ID: <437776.c3246503699@nixpkgs.nixlore.dev>
In-Reply-To: <437776@nixpkgs.nixlore.dev>
References: <437776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437776#issuecomment-3246503699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I prefer not using `pnpmWorkspaces` because that let's us use a single `pnpmDeps` for all immich-related packages.

> Also, I noticed you removed the `open-api/typescript-sdk` derivation, is there a reason for that?

I find running `pnpm --filter @immich/sdk build` in addition to whatever we're building simpler than copying around files. The latter also seems more fragile.
