From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Fri, 27 Feb 2026 01:53:14 +0000
Message-ID: <494226.c3970263236@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-3970263236
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could. I thought inputs to `passthru.tests` scripts/derivations (`octave/run-pkg-test.nix`) would not end up in the package's normal input closure. Is that not the case? Or are you concerned that the test derivation's closure will get bigger?
