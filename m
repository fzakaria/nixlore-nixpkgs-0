From: "Daste745" <Daste745@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Fri, 05 Dec 2025 11:43:24 +0000
Message-ID: <467188.c3616551664@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3616551664
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] and introduce `prisma` as a package pointing at `prisma_6`

I think it should be the other way around. `prisma` should be an alias for the latest version, and `prisma_6` should be used in places where they didn't yet migrate to prisma 7. I think that's also what @aqrln meant in the prev. reply.
