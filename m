From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rns: workaround to add missing `lxmf` dependency
Date: Thu, 04 Jun 2026 19:01:48 +0000
Message-ID: <527964.c4625240243@nixpkgs.nixlore.dev>
In-Reply-To: <527964@nixpkgs.nixlore.dev>
References: <527964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527964#issuecomment-4625240243
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I don't use `rns`, I'd like to help: Maybe the model `optiland` uses will work for you?

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/optiland/package.nix

I think it is better then using `overridePythonAttrs` because this way Hydra doesn't have to build 2 `rns` derivations.
