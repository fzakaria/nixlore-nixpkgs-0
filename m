From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adjustor: init at 3.11.8
Date: Tue, 21 Oct 2025 10:24:33 +0000
Message-ID: <453542.c3425841728@nixpkgs.nixlore.dev>
In-Reply-To: <453542@nixpkgs.nixlore.dev>
References: <453542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453542#issuecomment-3425841728
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did adjust my version a bit to fit better with nixpkgs semantics for this PR, and something might have been broken by that. I'll have to actually figure out how to test and debug it sometime this weekend (I'll be away until then), but if you'd like to go bug hunting, here's the version that definitely works on my GPD Win Max 2.

https://github.com/acuteaura/universe/blob/3a6db84bbb6be6862f6b16df2d4b864383c56c90/overlays/hhd.nix
https://github.com/acuteaura/universe/blob/3a6db84bbb6be6862f6b16df2d4b864383c56c90/packages/adjustor/default.nix
https://github.com/acuteaura/universe/blob/3a6db84bbb6be6862f6b16df2d4b864383c56c90/packages/hhd/package.nix
