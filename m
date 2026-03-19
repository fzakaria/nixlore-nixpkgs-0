From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixtamal: split into two outputs (bin/lib)
Date: Thu, 19 Mar 2026 09:56:53 +0000
Message-ID: <500843.c4089001301@nixpkgs.nixlore.dev>
In-Reply-To: <500843@nixpkgs.nixlore.dev>
References: <500843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500843#issuecomment-4089001301
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than being a bit safer with the `"$var"` string escaping

I don’t understand this sentence.

> this looks & runs okay on my end.

Thanks for testing!

> Do we want `dune install -j "$NIX_BUILD_CORES" …`—or’s it not matter?

I don’t know. Do you think `dune` can use several cores when installing?
