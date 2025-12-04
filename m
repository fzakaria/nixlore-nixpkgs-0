From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prisma, prisma-engines: 6.18.0 -> 7.0.1
Date: Thu, 04 Dec 2025 20:37:18 +0000
Message-ID: <467188.c3614229225@nixpkgs.nixlore.dev>
In-Reply-To: <467188@nixpkgs.nixlore.dev>
References: <467188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467188#issuecomment-3614229225
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking at this PR, @aqrln

> prisma/prisma-engines would be aliases that already point at prisma_7/prisma-engines_7 or something like that but *_6 packages should still be available.

Very well. Will set this to draft and make further changes.

I will:
- rename current package to prisma_6 and introduce prisma as a package pointing at prisma_6, and
- introduce this change as prisma_7

Thank you again
