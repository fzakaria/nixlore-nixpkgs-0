From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Sat, 22 Nov 2025 00:54:50 +0000
Message-ID: <439258.c3565174797@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3565174797
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *almost* have a fix for the `hashable` `dontCheck`, I'm just missing the spoons to fix that up rn (and I'm unsure if upstream would even accept it, given their responses on the bug report…)

All the `crypton`-related `dontCheck`s are quite unfortunate indeed though.
