From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: add requests socks support
Date: Sun, 31 Aug 2025 05:40:48 +0000
Message-ID: <438535.c3239792699@nixpkgs.nixlore.dev>
In-Reply-To: <438535@nixpkgs.nixlore.dev>
References: <438535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438535#issuecomment-3239792699
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe appending `++ requests.optional-dependencies.socks` is more obvious (since we are not using pysocks ourselves). Also, adding a comment about the reason for its inclusion might be useful.

Sure. I didn't know that option existed. I'll replace it.
