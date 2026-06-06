From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.instrument-control: Build from source and 0.10.0 -> 0.10.1
Date: Sat, 06 Jun 2026 01:18:07 +0000
Message-ID: <528634.c4636784548@nixpkgs.nixlore.dev>
In-Reply-To: <528634@nixpkgs.nixlore.dev>
References: <528634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528634#issuecomment-4636784548
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package still cannot run the package tests in CI because they rely on TCP & UDP connections to external servers over the network. These tests are not easy to disable (Octave has no mechanism to disable tests) or change to local (within the test) servers, since they rely on certain HTTP headers coming back.
