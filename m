From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilinos-mpi: 16.1.0 -> 17.2.0
Date: Sat, 29 Aug 2026 10:15:09 +0000
Message-ID: <557387.r5057649627@nixpkgs.nixlore.dev>
In-Reply-To: <557387@nixpkgs.nixlore.dev>
References: <557387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557387#pullrequestreview-5057649627
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `trilinos`, `trilinos-mpi` was primarily packaged for `xyce-parallel`. Until the latter starts supporting the latest version of trilinos, we should either stick to a version compatible with `xyce-parallel`, or, if somebody needs a newer version, introduce `trilinos_16-mpi` in a similar way as it was done with `trilinios`.
