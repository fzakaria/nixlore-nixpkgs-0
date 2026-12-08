From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensplat: drop dependencies vendored upstream since 1.2.0
Date: Tue, 08 Dec 2026 07:17:00 +0000
Message-ID: <599017.c7509322246@nixpkgs.nixlore.dev>
In-Reply-To: <599017@nixpkgs.nixlore.dev>
References: <599017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599017#issuecomment-7509322246
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. I would have preferred to unvendor stuff instead, but I tried a bit before, and it's not worth the brittleness.
(I haven't executed the validation, and I tried the previous validation you showed with a bunch of random points, which resulted in opensplat succeeding, but the generated .splat file didn't show anything. I might have a look whether this one works later, when my GPU is "free" again…)
