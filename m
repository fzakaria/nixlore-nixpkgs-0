From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Tue, 11 Aug 2026 20:11:06 +0000
Message-ID: <542722.c5258294357@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5258294357
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though so far the updating couldn't fully be automated, finding the right commit id that's baked into the firmware, and pdm version string, was done manually.

This is something I can address upstream.

> And sometimes other changes required manual tweaks to the expression.

This is something I can also address upstream by adding a CI job that tests if source updates break the nixpkgs build.

> I'm generally open to more help with packaging.

I have no problem with putting in a significant effort into nixpkgs considering that e.g. the Windows installer is done 100% with Nix.
