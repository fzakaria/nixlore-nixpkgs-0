From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixos/`: remove references to the xorg namespace
Date: Mon, 26 Jan 2026 16:12:58 +0000
Message-ID: <482828.c3800422193@nixpkgs.nixlore.dev>
In-Reply-To: <482828@nixpkgs.nixlore.dev>
References: <482828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482828#issuecomment-3800422193
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkfontdir` is just an alias to `mkfontscale`, i didn't deduplicate the `nativeBuildInputs` to reduce the number of rebuilds (which doesn't apply to nixos modules)
