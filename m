From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: expose a `postgresql.callPackage` function
Date: Mon, 27 Oct 2025 14:47:48 +0000
Message-ID: <456212.c3451670977@nixpkgs.nixlore.dev>
In-Reply-To: <456212@nixpkgs.nixlore.dev>
References: <456212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456212#issuecomment-3451670977
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to anything that moves `postgresqlPackages` towards a "regular package set like all the others" (ofc, that's a challenge, because all these package sets are different... - it's a big task to unify them all). `.callPackage` seems useful.
