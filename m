From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: point meson's ukify pefile probe at the runtime python
Date: Sun, 03 May 2026 22:41:51 +0000
Message-ID: <506081.c4367354813@nixpkgs.nixlore.dev>
In-Reply-To: <506081@nixpkgs.nixlore.dev>
References: <506081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506081#issuecomment-4367354813
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is correct, but requires a patch to systemd since it's using meson wrong. But that patch should probably be upstream. Do we want the patch? Obviously we should submit it upstream, but do we merge the patch in nixpkgs before it's merged upstream? @nikstur?

Your solution looks correct to me and I think we should implement it ASAP. If we immediately submit this patch upstream, then I'm fine with merging the patch before upstream merged it. We should just add a comment liking to the upstream fix so that we remove it with the next version of systemd.

I also think upstream would likely accept the patch.
