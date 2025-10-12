From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Sun, 12 Oct 2025 01:36:50 +0000
Message-ID: <445120.r3327760464@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#pullrequestreview-3327760464
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was giving this a more thorough read-through and building it again to sanity check that no other Darwin build failures occur but I hit an unrelated issue (that causes Idris2 even on the `master` branch today to fail to build on Darwin) so I'll hit pause and wait for that to be resolved if I can't quickly fix the [existing issue](https://github.com/NixOS/nixpkgs/pull/444854#issuecomment-3393811434) myself.
