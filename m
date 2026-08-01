From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.15.22 -> 0.16.0
Date: Sat, 01 Aug 2026 12:47:03 +0000
Message-ID: <545026.c5151485279@nixpkgs.nixlore.dev>
In-Reply-To: <545026@nixpkgs.nixlore.dev>
References: <545026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545026#issuecomment-5151485279
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, this update broke `python3Packages.datamodel-code-generator` (and several hundred jobs depending on it transitively). https://hydra.nixos.org/build/340027568/nixlog/1 Maintainers: @Tochiaha

Thanks for the heads up. Fixed in #548078.
