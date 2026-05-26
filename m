From: "ultrasaw" <ultrasaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: fix non-deterministic Darwin build
Date: Tue, 26 May 2026 14:16:30 +0000
Message-ID: <522749.c4544931592@nixpkgs.nixlore.dev>
In-Reply-To: <522749@nixpkgs.nixlore.dev>
References: <522749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522749#issuecomment-4544931592
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 I did observe this locally before, but I can’t reproduce it on current `master` anymore...
I re-tested both:
`nix build --file . jdupes --no-link`
`nix build --file . jdupes --rebuild --no-link`
and the same sequence for `pkgsx86_64Darwin.jdupes`; both rebuild checks pass now 🫨 

thanks for taking a look man!
