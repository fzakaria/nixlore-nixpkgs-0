From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Tue, 11 Aug 2026 15:55:22 +0000
Message-ID: <544393.c5255546881@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#issuecomment-5255546881
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the upstream flake. If you're running it too, are you also getting a warning with the WSI layer?

~~FWIW the healthcheck in moonshine 0.13.5 hardcodes paths and hence won't find the layer in the nix store, but it should still be loading fine if set up properly (see graphics.extraPackages). The healthcheck itself should also be fixed in the latest moonshine version (which hasn't landed in nixpkgs yet).~~

EDIT: Woops, I had already replied to your comment... but yeah, new information here is `graphics.extraPackages` and the upstream healthcheck fix :sweat_smile:
