From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] igraph: 0.10.17 -> 1.0.0
Date: Wed, 24 Sep 2025 10:57:45 +0000
Message-ID: <445482.c3327765710@nixpkgs.nixlore.dev>
In-Reply-To: <445482@nixpkgs.nixlore.dev>
References: <445482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445482#issuecomment-3327765710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the following packages are broken by this update:

- [ ] hal-hardware-analyzer https://github.com/emsec/hal/issues/623
cc @risicle @SCOTT-HAMILTON 
- [x] python3Packages.igraph
- [x] python3Packages.leidenalg https://github.com/vtraag/leidenalg/pull/209
- [ ] python312Packages.textnets https://github.com/jboynyc/textnets/issues/66
cc @jboynyc
