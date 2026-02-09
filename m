From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 23:05:21 +0000
Message-ID: <487363.c3874340598@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3874340598
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you work with openroad and yosys to fix it?

Nix is unique in that multiple binaries don't pose a major problem, we aren't a distro that has to have a canonical abc binary for the whole system. And another abc is small potatoes in FPGA/ASIC toolchain hell, but I agree it's not amazing in abstract.

I am definitely on the side of not breaking existing stuff. Users shouldn't have to do pinning like that to get a known-good toolchain. Upstream is already doing the pinning, for whatever reason, so it would take significant evidence to believe we should ignore that.

I can't test my designs for a bit unfortunately. I also can't upstream them into Nixpkgs.
