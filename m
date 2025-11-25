From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Tue, 25 Nov 2025 14:26:37 +0000
Message-ID: <443726.c3575916274@nixpkgs.nixlore.dev>
In-Reply-To: <443726@nixpkgs.nixlore.dev>
References: <443726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443726#issuecomment-3575916274
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

his concerns are mostly on my planned deprecation (which probably won't happen for a good while, and is not touched in this PR) of `builtins.fetchTarball` in nixpkgs (i.e. forcing users relying on the builtin fetcher code path in `pkgs/build-support/coq/meta-fetch/default.nix` to use builtin fetcher in their own tree)

i do have a poc (https://github.com/rocq-community/coq-nix-toolbox/pull/393) but even myself agree that this requires pretty significant efforts from downstream users to migrate
