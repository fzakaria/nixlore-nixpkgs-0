From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rPackages: update CRAN and BioC, add license metadata
Date: Wed, 21 Oct 2026 21:39:24 +0000
Message-ID: <576371.c6327145691@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371#issuecomment-6327145691
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did most of the simple fixes for packages starting with lowercase char.

I didn't have time to build the deps for `neuroim2`, but adding `pkgs.zlib` should probably be enough for it.
