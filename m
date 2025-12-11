From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add freeformType to ensureClauses option
Date: Thu, 11 Dec 2025 06:07:50 +0000
Message-ID: <467286.c3640365776@nixpkgs.nixlore.dev>
In-Reply-To: <467286@nixpkgs.nixlore.dev>
References: <467286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467286#issuecomment-3640365776
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther 
I added the validation.
I also updated the tests I locally tested with `nix build ".#nixosTests.postgresql.postgresql.postgresql_18.postgresql-clauses"`.

@Ma27
Should I keep or remove the documentation for the submodule options of ensureClauses?
