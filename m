From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2025-05-15 -> 0-unstable-2026-07-19
Date: Wed, 05 Aug 2026 11:32:46 +0000
Message-ID: <542537.c5191189185@nixpkgs.nixlore.dev>
In-Reply-To: <542537@nixpkgs.nixlore.dev>
References: <542537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542537#issuecomment-5191189185
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I think I got it now. My patch removed the command line tool `ioquake` which is not needed for Mac, but which all dependent packages need, which is why *they* fail. 🤦

Ok, so we need to add the shell binary back as a symlink / wrapper or a custom shell script perhaps.
