From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Mon, 29 Jun 2026 09:05:19 +0000
Message-ID: <536489.c4830737595@nixpkgs.nixlore.dev>
In-Reply-To: <536489@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#issuecomment-4830737595
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure if this should be in Nixpkgs, as Nixpkgs is mainly for software while this builds CAD models.

AFAIK, Nixpkgs don't have a criteria about which packages to include.
There used to be proposals to keep only "core" packages in Nixpkgs, but it is widely opposed due to potential maintenance difficulties.

Unless adding such package set brings maintenance difficulties or uses Nix features not allowed in Nixpkgs, it's fine to include them so long as someone is willing to maintain it.
