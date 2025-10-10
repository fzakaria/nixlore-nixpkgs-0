From: "crtschin" <crtschin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.hpqtypes: fix passing libpq as lib
Date: Fri, 10 Oct 2025 13:17:06 +0000
Message-ID: <450594.c3390047915@nixpkgs.nixlore.dev>
In-Reply-To: <450594@nixpkgs.nixlore.dev>
References: <450594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450594#issuecomment-3390047915
X-GitHub-Login: crtschin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> log and hpqtypes-effectful should also be reasonably easy to fix I think, I'll take a look at those as well.

Fixed `hpqtypes-effectful`, `log` is deprecated so I won't bother. How can I tell CI to ignore that one? Do I add it to the `broken.yaml` file?
