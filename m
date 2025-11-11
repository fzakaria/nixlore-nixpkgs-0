From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeffects: 7.2.5 -> 8.0.3
Date: Tue, 11 Nov 2025 15:09:24 +0000
Message-ID: <460185.c3517358599@nixpkgs.nixlore.dev>
In-Reply-To: <460185@nixpkgs.nixlore.dev>
References: <460185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460185#issuecomment-3517358599
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching out the dependency requirement seems hacky and like it might break in the future. 

Have you tried adding kdePackages.libplasma to the buildInputs? It seems to provide `/nix/store/h2k1w7d2ybn15ic9xyg5pxgwywrmifiz-libplasma-6.5.1/lib/qt-6/qml/org/kde/kirigami`
