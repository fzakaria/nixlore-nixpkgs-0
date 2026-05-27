From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Wed, 27 May 2026 17:16:29 +0000
Message-ID: <463804.c4556861065@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-4556861065
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Feyorsh I merged this as part of the Sage update, but chk_fhan4 and chk_fhan9 segfault on aarch64-darwin: https://cache.nixos.org/log/49jbwzhvf630hlk4b920y880lgx1zhj5-giac-2.0.0-19.drv -- not sure if this was due to a giac change between -18 and -19, or if it is caused by some other change.
