From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Wed, 27 Aug 2025 07:27:32 +0000
Message-ID: <436434.r3158663845@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#pullrequestreview-3158663845
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this looks good. Fits into `mapAttrs'` pattern.

I would like to ask to rewire the duplicate code paths, and add some tests in `misc.nix` before merging.
