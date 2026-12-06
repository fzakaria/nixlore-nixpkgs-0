From: "DDoSolitary" <DDoSolitary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems, nixos/ldso, nix-ld, ld-audit-search-mod: use the expanded dynamic linker path
Date: Sun, 06 Dec 2026 16:45:28 +0000
Message-ID: <598019.c7461004804@nixpkgs.nixlore.dev>
In-Reply-To: <598019@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019#issuecomment-7461004804
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ld-audit-search-mod relies on LD_AUDIT to work, which I think musl's dynamic linker doesn't support. The change itself LGTM though.
