From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.3.0 -> 4.3.1
Date: Thu, 04 Jun 2026 13:41:57 +0000
Message-ID: <523395.c4622694456@nixpkgs.nixlore.dev>
In-Reply-To: <523395@nixpkgs.nixlore.dev>
References: <523395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523395#issuecomment-4622694456
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but am a bit surprised

Maybe helpful: I have a Threadripper that I do many parallel builds with high per-build thread counts on, and the [IO device pressure](https://docs.kernel.org/accounting/psi.html) onto the single disk that covers my entire Nix store can get *pretty bad* at times. Building coolercontrol from your branch into my system config also happened to require a from-source build of Qt on my end, so that prolly didn't help with pressure.

> Let me know if you think that would be ok.

Looks fine.

> These tests are generally all unit tests for internal logic - IMO they don't really apply for building packages, they are more for development and our pipelines.

I think those are fine to keep, since end-users may choose to apply arbitrary patches to these packages that could affect internal logic? More tests is rarely a bad thing :).
