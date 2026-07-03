From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:54:07 +0000
Message-ID: <527821.c4871652328@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#issuecomment-4871652328
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case you want to stay on iocaine 2.5.1, you'll still need to add `git+https://git.madhouse-project.org/iocaine/iocaine/?ref=iocaine-2.x` (I think that's correct) as an input for the module - that flake also has the package, which you'll unfortunately then need to build from source (or fetch some commit of nixpkgs with 2.5.1 and get that from hydra while it's still there)
