From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Cosmic stable 1.0.14
Date: Wed, 27 May 2026 16:10:49 +0000
Message-ID: <524670.c4556361991@nixpkgs.nixlore.dev>
In-Reply-To: <524670@nixpkgs.nixlore.dev>
References: <524670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524670#issuecomment-4556361991
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this isn't a bad version bump. Something else is off. I get a different `cargoHash` each time I try to set it for `cosmic-idle`. And yes, that includes setting an empty hash and doing a `nix-build -A cosmic-idle.cargoDeps`. This too yields a different hash every time I run it.

Plus, the `src` hasn't changed so this shouldn't even happen.
