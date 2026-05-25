From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium 148.0.7778.178 build fails on nixos/release-25.11 (Dependency failed)
Date: Mon, 25 May 2026 08:02:07 +0000
Message-ID: <523780.c4532608031@nixpkgs.nixlore.dev>
In-Reply-To: <523780@nixpkgs.nixlore.dev>
References: <523780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523780#issuecomment-4532608031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `chromium` itself was fine at the point the channel got bumped.  The channel can't update without it anyway, as it's in the blocker set.

It failed for the first time but it succeeded before channel advanced.  Hydra is just... hard to read in this respect.  What people are running into are other failures which are _not_ in the channel-blocking set, e.g. ungoogled-chromium and some electron variants (and some other smaller builds).
