From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Sun, 18 Oct 2026 12:32:29 +0000
Message-ID: <564651.c6249954438@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6249954438
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would probably be nicer. Ideally, this kind of check would be conditioned on something like `config.checkMeta`, so only Nixpkgs CI has to pay the cost. Of course, this isn't under `meta`, and it's a tiny cost - but just the ideal solution.

Thanks!

How would adding `config.checkMeta` work here? Just as an extra `if config.checkMeta then ... else ...` wrapped around the current implementation? I don't have a good grasp of the cost of various nix operations, but that doesn't look like it would help much - am I missing something / should `config.checkMeta` be used differently?
