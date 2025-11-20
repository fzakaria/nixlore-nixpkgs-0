From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Disable AltiVec optimisations on non-ppc64le
Date: Thu, 20 Nov 2025 14:55:23 +0000
Message-ID: <462734.c3558488265@nixpkgs.nixlore.dev>
In-Reply-To: <462734@nixpkgs.nixlore.dev>
References: <462734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462734#issuecomment-3558488265
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might make sense to report the test fails upstream though, chances are you are the first person actually running ppc in a long while.

Assertion failure seems gone when testing on SDL main, but the violation of the baseline requirement for 32-bit and big-endian 64-bit POWER should still be a valid reason for disabling this.
