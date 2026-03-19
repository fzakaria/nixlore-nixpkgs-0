From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 09:43:06 +0000
Message-ID: <500843.r3973919081@nixpkgs.nixlore.dev>
In-Reply-To: <500843@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#pullrequestreview-3973919081
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Other than being a bit safer with the `"$var"` string escaping, this looks & runs okay on my end. Do we want `dune install -j "$NIX_BUILD_CORES" …`—or’s it not matter?

Reviewed-by: toastal <toastal@users.noreply.github.com>
