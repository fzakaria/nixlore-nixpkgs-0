From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] lemmy: 0.19.18 -> 0.19.19, use pnpm_11
Date: Tue, 21 Jul 2026 14:21:18 +0000
Message-ID: <544036.c5035191115@nixpkgs.nixlore.dev>
In-Reply-To: <544036@nixpkgs.nixlore.dev>
References: <544036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544036#issuecomment-5035191115
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this not contain a commit with the update of lemmy itself?

It appeared that https://github.com/NixOS/nixpkgs/pull/531402 was not backported, I'm not sure whether it's reasonable to also backport that in the same PR too.

Another alternative is to directly regenerate pnpm hashes without updating lemmy.
