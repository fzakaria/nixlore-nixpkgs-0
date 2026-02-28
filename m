From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Sat, 28 Feb 2026 00:09:52 +0000
Message-ID: <494226.c3975805731@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-3975805731
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could. I thought inputs to `passthru.tests` scripts/derivations (`octave/run-pkg-test.nix`) would not end up in the package's normal input closure. Is that not the case? 

That is the case.

> Or are you concerned that the test derivation's closure will get bigger?

Yes.
