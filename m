From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use finalAttrs.finalPackage.doCheck
Date: Sat, 18 Jul 2026 19:40:55 +0000
Message-ID: <543265.r4729177540@nixpkgs.nixlore.dev>
In-Reply-To: <543265@nixpkgs.nixlore.dev>
References: <543265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543265#pullrequestreview-4729177540
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for pointing this out- three of these packages are ones that I added within the past few months, and I didn't know about the issue with `finalAttrs.doCheck`.  Of course this isn't your responsibility, but I'm actually asking: Is this documented anywhere?  Having heard it, the problem seems obvious, but I (clearly) didn't see it ahead of time.

Reviewed-by: coolcuber <coolcuber@users.noreply.github.com>
