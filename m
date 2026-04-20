From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Mon, 20 Apr 2026 10:31:16 +0000
Message-ID: <505221.c4279882564@nixpkgs.nixlore.dev>
In-Reply-To: <505221@nixpkgs.nixlore.dev>
References: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221#issuecomment-4279882564
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and stacked on #511704 and #511706, which extract the two docker-test dontCheck overrides out of the IHP block:

- #511704 unbreaks `postgresql-types` and runs its `unit-tests` suite
- #511706 drops `postgresql-simple-postgresql-types` from transitive-broken.yaml and adds a top-level `dontCheck`

Once those merge, rebasing this branch onto `haskell-updates` will leave only the IHP commit.
