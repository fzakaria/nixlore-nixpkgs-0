From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma,prisma-engines: 6.7.0 -> 6.18.0
Date: Thu, 16 Oct 2025 12:40:16 +0000
Message-ID: <451376.c3410714619@nixpkgs.nixlore.dev>
In-Reply-To: <451376@nixpkgs.nixlore.dev>
References: <451376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451376#issuecomment-3410714619
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs `documenso` is on an [over 2 years old version](https://github.com/documenso/documenso/releases/tag/v0.9), so I feel like it should also be bumped to the latest version. There would still be an incompatibility in the prisma version.

Does overriding `prisma` and `prisma-engines` from nixpkgs in the `documenso` package sound sensible, or do we want to avoid such patches? I'm doing something similar for development of a different project, but using prisma from node_modules (`bunx prisma`) and overriding `prisma-engines` to the correct version with an overlay.
