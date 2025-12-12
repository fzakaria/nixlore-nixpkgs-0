From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:25:36 +0000
Message-ID: <469975.c3644747421@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#issuecomment-3644747421
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's failing for me with `--option sandbox false`. If you look under the error message, it will tell you to check `nix log /nix/store/vncyrk4xwvrr7c9arw7czc9d3bxcv0k1-python3.12-chromadb-1.3.6.drv` for the details.

I filed https://github.com/chroma-core/chroma/issues/6029 which is the thing to do when you discover a bug

Stand by for a suggested fix.
