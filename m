From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Cosmic stable 1.0.14
Date: Wed, 27 May 2026 15:51:02 +0000
Message-ID: <524670.c4556198457@nixpkgs.nixlore.dev>
In-Reply-To: <524670@nixpkgs.nixlore.dev>
References: <524670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524670#issuecomment-4556198457
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix won't rebuild a FOD if you have a matching path in your store.  Try changing the hash to something non-existent and see what you get.
