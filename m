From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpiCheckPhaseHook: don't clobber $version with mpichversion output
Date: Thu, 03 Dec 2026 02:44:46 +0000
Message-ID: <596668.c7365815045@nixpkgs.nixlore.dev>
In-Reply-To: <596668@nixpkgs.nixlore.dev>
References: <596668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596668#issuecomment-7365815045
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the two `firedrake` build failures should be handled by my other PR https://github.com/NixOS/nixpkgs/pull/596447.

`dcgm` fails to build on `master` in the same way. `prometheus-dcgm-exporter` depends on `dcgm`. `siesta` seems like a parallel-build race, since it is complaining about a missing `lua.h`.
