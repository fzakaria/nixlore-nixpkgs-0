From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versatiles: 2.0.1 -> 3.1.0
Date: Mon, 05 Jan 2026 21:03:19 +0000
Message-ID: <475868.c3712077008@nixpkgs.nixlore.dev>
In-Reply-To: <475868@nixpkgs.nixlore.dev>
References: <475868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475868#issuecomment-3712077008
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently looking how to avoid building the package twice. Once release and once probably for testing. I asked the maintainer and he said that it should be okay to skip testing in the installation progress as its intensivly done before creating the releases. I hope to find a solution that combines testing with building once.

You are talking about the `buildPhase` and the `checkPhase`? This is common across all rust packages in nixpkgs, but the package is not built twice: https://nixos.org/manual/nixpkgs/unstable/#running-package-tests.
