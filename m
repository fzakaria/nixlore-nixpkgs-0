From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 22:41:24 +0000
Message-ID: <484414.c3807879662@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#issuecomment-3807879662
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, it should be a bit more straightforward now, and easier to reason about. I also removed myself from the maintainers list, @GaetanLepage. I am currently running nixpkgs-review again to see if the ocaml version constraint is high enough to prevent breaking packages. `cmdliner` 2.1.0 was released Nov 2025, and the latest ocaml version was released Oct 2025. This is obviously not a great metric for determining which version of cmdliner to use in this case, since 2.1.0 still supports 4.08+, but it will at least avoid needing to make major changes while packages catch up.
