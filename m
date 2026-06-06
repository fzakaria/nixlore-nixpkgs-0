From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.instrument-control: 0.10.0 -> 0.10.1
Date: Sat, 06 Jun 2026 01:17:58 +0000
Message-ID: <525845.c4636783971@nixpkgs.nixlore.dev>
In-Reply-To: <525845@nixpkgs.nixlore.dev>
References: <525845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525845#issuecomment-4636783971
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed in favor of #528634, which fixes testing issues.

This package still cannot run the package tests in CI because they rely on TCP & UDP connections to external servers over the network. These tests are not easy to disable (Octave has no mechanism to disable tests) or change to local (within the test) servers, since they rely on certain HTTP headers coming back.
