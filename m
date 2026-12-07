From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: 420 -> 461, modernize
Date: Mon, 07 Dec 2026 22:07:46 +0000
Message-ID: <598455.c7497650122@nixpkgs.nixlore.dev>
In-Reply-To: <598455@nixpkgs.nixlore.dev>
References: <598455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598455#issuecomment-7497650122
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I did this in a local branch already and then forgot to actually make a PR. upstream changed how cmake works, so ./dont_fetch_dependencies.patch can be removed (see https://github.com/DrymarchonShaun/nixpkgs/commit/86f7acd40b05362174afa1029114e41c08cb1c77).

I also realized we have `lib.licenses.valveSDK` which I believe is the license for the steamworks SDK, instead of using the generic `unfree` one.
