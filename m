From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Sun, 17 Aug 2025 21:04:47 +0000
Message-ID: <434360.r3126457373@nixpkgs.nixlore.dev>
In-Reply-To: <434360@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#pullrequestreview-3126457373
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

OK, from what I understand, just omitting the `node` argument would work nicely with Canonical References. I just made a minor suggestion.

Please think about the name once more, maybe this should be called something like:
 - `fetchFromRadicleHttpd` (for now, `radicle-httpd` is really the only server compatible with this)
 - `fetchFromRadicleBridge` as we're using the given seed as a "bridge" to the Radicle network. Maybe even rename the `seed` argument to `bridge`.
 - `fetchFromRadicleHttp`
 - `fetchFromRadicleSeed` as this will rely on a particular seed being available.
