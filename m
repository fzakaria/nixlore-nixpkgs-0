From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: serve config from the Nix store
Date: Wed, 17 Jun 2026 21:12:32 +0000
Message-ID: <525437.c4735533615@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437#issuecomment-4735533615
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have to test it out in case I'm missing something, but from looking at the [config reference](https://getqui.com/docs/configuration/reference), I think a small helper function sending camelCase to SCREAMING_SNAKE_CASE should be all that's needed (plus prefixing with `QUI__`).
