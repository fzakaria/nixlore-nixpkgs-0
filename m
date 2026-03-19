From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: 0.H -> 0.H-2025-07-10-0402
Date: Thu, 19 Mar 2026 21:47:47 +0000
Message-ID: <499867.c4093504875@nixpkgs.nixlore.dev>
In-Reply-To: <499867@nixpkgs.nixlore.dev>
References: <499867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499867#issuecomment-4093504875
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, since both stable and git seem to be failing on Nixpkgs master, I disabled the warning on both. Upstream [has a fix](https://github.com/CleverRaven/Cataclysm-DDA/pull/83499) for this, but it's not in their backport branch, and our `cataclysm-dda-git` is also behind it.

I don't really want to bump our `-git` in this PR, since #461699 already does that, too.
