From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: make sure MAC_OS_X_VERSION_MAX_ALLOWED is set
Date: Wed, 02 Dec 2026 22:59:35 +0000
Message-ID: <593177.c7361423787@nixpkgs.nixlore.dev>
In-Reply-To: <593177@nixpkgs.nixlore.dev>
References: <593177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593177#issuecomment-7361423787
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…and xdg-utils (the biggest user of resholve and thus python 2.7) is fine on hydra too: https://hydra.nixos.org/build/355945977
