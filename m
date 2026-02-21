From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Sat, 21 Feb 2026 19:04:03 +0000
Message-ID: <492298.c3939260948@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#issuecomment-3939260948
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With that spidermonkey patch applied, I could complete a game without crashes. I’ve done the following, but I guess there is a cleaner way to do this? Would it be preferred to use fetchpatch to get the patch from the 0 A.D. gitea rather than extracting it from the tarball?

Yes, use `fetchPatch` if you can.
