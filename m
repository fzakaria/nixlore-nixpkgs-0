From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.{crypton-x509-validation,tls}: Drop test disabling on powerpc64-linux, haskellPackages.crypton: Adjust comment about disabled tests
Date: Tue, 08 Dec 2026 18:49:41 +0000
Message-ID: <598526.c7527481133@nixpkgs.nixlore.dev>
In-Reply-To: <598526@nixpkgs.nixlore.dev>
References: <598526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598526#issuecomment-7527481133
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix is up as kazu-yamamoto/crypton#400: with it, crypton's test suite passes on ppc64 big-endian (0 of 3910 failures), so the `dontCheckIf` can go once a release containing it reaches nixpkgs.
