From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Thu, 01 Jan 2026 17:33:59 +0000
Message-ID: <472380.c3703932768@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#issuecomment-3703932768
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to backport this, but keep the alias as `prisma{,-engines}` -> `prisma{,-engines}_6`?
At some point apps are going to update to require Prisma 7 and it's also useful for local development.

If no one opposes I don't mind opening a PR soon.
