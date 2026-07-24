From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.psycopg.c: nuke libpq.dev refs in cython files
Date: Fri, 24 Jul 2026 15:15:08 +0000
Message-ID: <526000.c5071408844@nixpkgs.nixlore.dev>
In-Reply-To: <526000@nixpkgs.nixlore.dev>
References: <526000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526000#issuecomment-5071408844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the motivation is enough: we do not want to rely on development files, hence we nuke the reference. 

The closure size change is not big, but still worth it IMO.

Before: 243.72 MiB
After: 223.54 MiB
