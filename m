From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: coerce CGO_ENABLED to int
Date: Thu, 26 Nov 2026 17:45:49 +0000
Message-ID: <588071.c7199600853@nixpkgs.nixlore.dev>
In-Reply-To: <588071@nixpkgs.nixlore.dev>
References: <588071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588071#issuecomment-7199600853
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm a bit confused, honestly; why not just make it so that if it's a bool, coerce `true` to `1` and `false` to `0`? it sorta just "makes sense" to me that booleans would be fine in the nix layer here, since it is certainly a boolean value right now. it seems odd to forbid them.
