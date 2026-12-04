From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycurl: fix cross compilation
Date: Fri, 04 Dec 2026 19:23:45 +0000
Message-ID: <572633.c7421809508@nixpkgs.nixlore.dev>
In-Reply-To: <572633@nixpkgs.nixlore.dev>
References: <572633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572633#issuecomment-7421809508
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased onto latest master just in case, but try specifically using `nix-build -A pkgsCross.armv7l-hf-multiplatform.python3Packages.pycurl` with this PR checked out.
