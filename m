From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Tue, 21 Jul 2026 22:33:02 +0000
Message-ID: <540913.c5039702841@nixpkgs.nixlore.dev>
In-Reply-To: <540913@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#issuecomment-5039702841
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i remember correct, it was with the patch of this PR. I applied it with `git am` and then ran  `nix-build -A {package-that-depends-on-pandoc}`

Edit: I just tried to build it again and everything seemed to check out, so feel free to ignore (maybe I accidentally built the previous build without the PR?)
