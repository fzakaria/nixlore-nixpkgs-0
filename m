From: "clotodex" <clotodex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.bitsandbytes: Build requires "transitive" compilers from torch source - fails with torch-bin; Missing dependency ninja
Date: Thu, 06 Nov 2025 05:48:32 +0000
Message-ID: <454501.c3495199952@nixpkgs.nixlore.dev>
In-Reply-To: <454501@nixpkgs.nixlore.dev>
References: <454501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454501#issuecomment-3495199952
X-GitHub-Login: clotodex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, this does compile again. Packaging this in a docker image (10 gigs) It still leads to a very large image (trying to get it down to similar like the runtime docker images - which are 4 gigs). There are a lot of non-runtime things packaged by default. But this is outside the scope of this issue.
