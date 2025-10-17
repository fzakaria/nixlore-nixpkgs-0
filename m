From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.7.0 -> 6.18.0
Date: Fri, 17 Oct 2025 12:30:44 +0000
Message-ID: <451376.c3415379925@nixpkgs.nixlore.dev>
In-Reply-To: <451376@nixpkgs.nixlore.dev>
References: <451376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451376#issuecomment-3415379925
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs documenso is on an [over 2 years old version](https://github.com/documenso/documenso/releases/tag/v0.9), so I feel like it should also be bumped to the latest version. There would still be an incompatibility in the prisma version.

This version of `documenso` is two major releases of `prisma` behind: https://github.com/documenso/documenso/blob/v0.9/packages/prisma/package.json#L17

If patching it to use newer `prisma` and `@prisma/client` works (i.e. it successfully builds and doesn't crash at run time), then I guess it's okay. Otherwise it might be easier to bump `documenso` to latest first. Then it would at least be on Prisma 6.x, and patching it to use `6.17` instead of `6.8` shouldn't cause any issues.
