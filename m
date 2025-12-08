From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.magika: refactor
Date: Mon, 08 Dec 2025 01:56:26 +0000
Message-ID: <468596.c3624157833@nixpkgs.nixlore.dev>
In-Reply-To: <468596@nixpkgs.nixlore.dev>
References: <468596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468596#issuecomment-3624157833
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At some point I'll have to add the rust version of it too, but need to find some time

The rust version has been added: [magika-cli](https://search.nixos.org/packages?channel=unstable&show=magika-cli&query=magika)

The python/maturin build script just rebuilds the same rust binary, not building any native libraries for the python package.
