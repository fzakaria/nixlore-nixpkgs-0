From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Wed, 15 Apr 2026 16:02:27 +0000
Message-ID: <509615.c4253577584@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#issuecomment-4253577584
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we only need to build the driver symbols, not the entire test, right? I'd argue that building that is actually doable. Not sure if that's really exposed, but perhaps we could do so with some kind of map function to get the evaluated test-driver. Probably needs to be done in several batches to not run into OOM.

the other PR was about the driver itself. this here tests each and every testScript.
