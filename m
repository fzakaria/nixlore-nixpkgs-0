From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Thu, 04 Dec 2025 10:11:51 +0000
Message-ID: <467188.c3611294199@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3611294199
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't replace Prisma 6 with Prisma 7 but we should have both for the time being. Prisma 7 is a big change, and it will take a while until projects migrate. We won't be able to build the packages like documenso that rely on `prisma` in nixpkgs with Prisma 7 right now. `prisma`/`prisma-engines` would be aliases that already point at `prisma_7`/`prisma-engines_7` or something like that but `*_6` packages should still be available.
