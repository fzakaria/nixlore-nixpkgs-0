From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systems: add wasip2
Date: Wed, 01 Jul 2026 14:28:38 +0000
Message-ID: <537433.c4856270970@nixpkgs.nixlore.dev>
In-Reply-To: <537433@nixpkgs.nixlore.dev>
References: <537433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537433#issuecomment-4856270970
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: I mentioned this in the buildRustCrate PR, but as far as I've noticed the toolchains from the rust-overlay repo work (presumably because they're using all of the bundled tools from upstream, while `pkgs.rustc` is in an awkward mix-and-fail-to-match state). If using those is acceptable, it's worth a shot for your amazingly coincidentally-timed use-case.
