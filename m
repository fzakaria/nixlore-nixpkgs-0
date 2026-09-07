From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 11:49:50 +0000
Message-ID: <559623.c5570182319@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5570182319
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Could you trigger a fresh `nixpkgs-review` for `audacity` on `aarch64-darwin`, targeting the updated PR head `a87b9587da72`?

I added `expat` as a direct build dependency to address the missing `expat.h` error and squashed the PR into one commit. The updated package builds on `x86_64-linux`, and the automatic Darwin evaluation passed, but the Darwin package build still needs verification. Thanks!
