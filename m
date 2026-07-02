From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 06:45:10 +0000
Message-ID: <537659.c4862930932@nixpkgs.nixlore.dev>
In-Reply-To: <537659@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#issuecomment-4862930932
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest splitting this PR into smaller more focussed ones. 
Treewide: Improve performance is probably hard to review. As @adisbladis already seems to have spotted a regression. 

I'd also suggest providing a reproducible script how eval improvement numbers were measured, such that a reviewer can run it and verify the numbers.

Regressions in those changes are very well possible because LLMs lack context of our downstream stability guarantees and commonly misinterpret subtle behaviors of nix.
