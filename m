From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: support for MIX_TARGET
Date: Wed, 27 Aug 2025 21:33:35 +0000
Message-ID: <437325.c3229812895@nixpkgs.nixlore.dev>
In-Reply-To: <437325@nixpkgs.nixlore.dev>
References: <437325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437325#issuecomment-3229812895
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mix can install/manage both mix and rebar3 dependencies, and this can be transparent in mix.exs but is recorded in mix.lock. See `:target` in https://hexdocs.pm/mix/Mix.Tasks.Deps.html#module-dependency-definition-options

deps_nix will also use `buildRebar3` for those deps. https://github.com/code-supply/deps_nix/blob/c0eaf43239d0707ac542472b98b3106e5d66fcc6/lib/deps_nix/derivation.ex#L120
