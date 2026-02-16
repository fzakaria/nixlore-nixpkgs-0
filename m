From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: 0.2025.11-unstable-2025-11-01 -> 0.2601.0
Date: Mon, 16 Feb 2026 10:20:25 +0000
Message-ID: <471679.c3907629930@nixpkgs.nixlore.dev>
In-Reply-To: <471679@nixpkgs.nixlore.dev>
References: <471679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471679#issuecomment-3907629930
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt why did you merge this when it doesn't even build? The srcHash is just "incremented", which isn't even a valid hash (try `nix hash convert --from base16 --hash-algo sha256 --to sri $(nix hash convert sha256-CC4CNizoi91dfyoNsaIqxAuBB62j8JB076QEIpncky1= --to base16)`)

@katjakwast in the future please try to make sure the package still builds after changing a PR (or mark it as a draft PR if it's not ready to be merged)
