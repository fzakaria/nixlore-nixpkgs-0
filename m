From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootVisionFive2: Remove overrideAttrs from opensbi
Date: Wed, 06 Aug 2025 11:14:39 +0000
Message-ID: <431413.c3159729662@nixpkgs.nixlore.dev>
In-Reply-To: <431413@nixpkgs.nixlore.dev>
References: <431413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431413#issuecomment-3159729662
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I made a mistake, that's only since OpenSBI 1.7, which I had assumed we updated to but we haven't.

However it's still caught because we require `pkgsCross.riscv64` rather than `pkgsCross.riscv64-embedded` by `meta.platforms = [ "riscv64-linux" ];`
