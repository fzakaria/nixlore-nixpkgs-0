From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Sat, 25 Apr 2026 16:38:32 +0000
Message-ID: <512253.c4320083937@nixpkgs.nixlore.dev>
In-Reply-To: <512253@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#issuecomment-4320083937
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sry I arrive late in reviewing process: with much work on  review and packaging but I worry this software might not fulfill the conditions required to be in nixpkgs (yet):
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package , namely the popularity aspect. 
I notice you already expose the lua package as a flake so it is already "easy" to consume (if you use flakes, else one ca use flake-compat :) ) for users. If you have trouble using your lua package out of tree let us know and we can improve the doc.
