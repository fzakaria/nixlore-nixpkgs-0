From: "SeqBra" <SeqBra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libportal: 0.9.1 -> 0.10.0
Date: Mon, 03 Aug 2026 20:34:00 +0000
Message-ID: <548917.c5171406394@nixpkgs.nixlore.dev>
In-Reply-To: <548917@nixpkgs.nixlore.dev>
References: <548917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548917#issuecomment-5171406394
X-GitHub-Login: SeqBra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Cannot build '/nix/store/bk3vlwwrygpym61qp5736j51nm9r4hyb-libportal-0.10.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k6j8c0yd7zk1l4302znf60m34726hhd3-libportal-0.10.0-devdoc
         /nix/store/mqgdglnkcq6cn6k0vr5qzqlm20c43q4j-libportal-0.10.0
         /nix/store/x7grs5k7fq21qsjxarj9bk2h1hgx7izn-libportal-0.10.0-dev
       Last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/cir2wpl6p43m2m0byg9qi3f4d8am0l9y-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/gyjwyz5ap0r8j5l4iszm0zlpgczq87di-libportal-fix-qt6.9-private-api-usage.patch
       > patching file libportal/portal-qt6.cpp
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file libportal/portal-qt6.cpp.rej
