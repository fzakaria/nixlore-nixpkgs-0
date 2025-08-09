From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supabase-cli: 2.23.7 -> 2.33.9
Date: Sat, 09 Aug 2025 15:09:55 +0000
Message-ID: <431891.c3171502093@nixpkgs.nixlore.dev>
In-Reply-To: <431891@nixpkgs.nixlore.dev>
References: <431891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431891#issuecomment-3171502093
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the hash I get is `sha256-bH/ifvyeZ57GRBzqa9efMKBs5/6U5O10gwpOsDt1Mdc=` and the vendorHash being `sha256-8gqUlnfyQ41IRa65jBs8SO9bLIE+Rh0iypZt5Ll3wtg=`.

With 10 feature updates as per semver I'd expect that there are changes to the program that would contribute to both a hash and vendorHash change.

You were likely not actually doing a complete rebuild and were missing the `--rebuild` flag and just getting a version that already exists in your nix store
