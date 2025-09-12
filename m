From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bitstream-{100dpi,75dpi,type1}: refactor, move to pkgs/by-name and rename from xorg.fontbitstream*, xorg.fontbitstreamspeedo: drop
Date: Fri, 12 Sep 2025 16:24:39 +0000
Message-ID: <442323.c3285953312@nixpkgs.nixlore.dev>
In-Reply-To: <442323@nixpkgs.nixlore.dev>
References: <442323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442323#issuecomment-3285953312
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and copy the xorg builder.sh to by-name for every package?

No, not that way. But the move to by-name should be functionally identical. If the hash isn't the same, at least the package's contents should be the same. Fixes should be separate, because they are.. just a different thing. (and for the reasoning mentioned above)
