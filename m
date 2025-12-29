From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] Recurse into python314Packages
Date: Mon, 29 Dec 2025 20:59:24 +0000
Message-ID: <462746.c3697532738@nixpkgs.nixlore.dev>
In-Reply-To: <462746@nixpkgs.nixlore.dev>
References: <462746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462746#issuecomment-3697532738
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a1fc63631222cf90afd3dee62819060e1a1d5693 `python3Packages.xarray: 2025.07.1 -> 2025.10.1` caused minor eval failure around `++` / `+` mix. Proposed a trivial fix as:

- https://github.com/NixOS/nixpkgs/pull/475144
