From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: include upstream patch for sqlite float-related test fixes
Date: Wed, 27 May 2026 17:17:54 +0000
Message-ID: <524845.c4556871038@nixpkgs.nixlore.dev>
In-Reply-To: <524845@nixpkgs.nixlore.dev>
References: <524845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524845#issuecomment-4556871038
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add tinysparql to sqlite's passthru.tests.

It's there: https://github.com/NixOS/nixpkgs/blob/70bf138dfe687985e108978de2c4c60e9f0adf32/pkgs/development/libraries/sqlite/default.nix#L146

It seems like the update just left the regressions for later:
> I'll try to look into / bisect this failure, but not as part of this patch.
https://github.com/NixOS/nixpkgs/pull/519724#issuecomment-4522226455
