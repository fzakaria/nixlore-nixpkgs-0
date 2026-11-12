From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.70 -> 0.71
Date: Thu, 12 Nov 2026 20:16:11 +0000
Message-ID: <587223.c6834825616@nixpkgs.nixlore.dev>
In-Reply-To: <587223@nixpkgs.nixlore.dev>
References: <587223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587223#issuecomment-6834825616
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 5 build failures above are fixed by:

- #587356 (`yosys-ghdl`)
- #587357 (`yosys-bluespec`)
- #587358 (`cynthion`, both Python variants)

All three can be merged before this PR.
