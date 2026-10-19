From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: fix build
Date: Mon, 19 Oct 2026 19:16:02 +0000
Message-ID: <575619.c6275244615@nixpkgs.nixlore.dev>
In-Reply-To: <575619@nixpkgs.nixlore.dev>
References: <575619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575619#issuecomment-6275244615
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those tests are failing because of `patchelf` which has been [reverted/fixed](https://github.com/NixOS/nixpkgs/pull/574271) but isn't ready. I think, we should just merge this fix and ignore the failing tests and watch for `patchelf` normalization which should fix it.
