From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Wed, 27 May 2026 08:49:10 +0000
Message-ID: <524173.c4552962606@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4552962606
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very strange, I can't reproduce it on cortex...

Indeed:
On cortex, the test passes. On Ampere, it crashes.



> If you take out the exclusion for the meshing test does it build on hydra?

Looks like it also crashes on Hydra: https://hydra.nixos.org/build/330599820/nixlog/1
