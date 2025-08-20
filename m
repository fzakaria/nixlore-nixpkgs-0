From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: fix cargoDeps inherited attribute overriding
Date: Wed, 20 Aug 2025 13:07:26 +0000
Message-ID: <435239.c3206266344@nixpkgs.nixlore.dev>
In-Reply-To: <435239@nixpkgs.nixlore.dev>
References: <435239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435239#issuecomment-3206266344
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lixStatic` [already fails to build on the `master` branch](https://hydra.nixos.org/build/294423428) with the same error message, so this is not a regression.
