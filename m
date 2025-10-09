From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: avoid filenames with an @ in them
Date: Thu, 09 Oct 2025 12:43:26 +0000
Message-ID: <450122.c3385696227@nixpkgs.nixlore.dev>
In-Reply-To: <450122@nixpkgs.nixlore.dev>
References: <450122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450122#issuecomment-3385696227
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this actually matter? Who even uses Nix to walk all of nixpkgs like this?

Well, I mean, I did, and this was the only file that prevented doing so, and it was introduced in the last couple months, and changing it wasn't hard, so I put out a tiny PR. Of course it's not the world's biggest issue. But it made testing that other PR more difficult.

Not having `@` signs in Nix names is a restriction that _maybe_ makes some sense but I didn't go down the rabbit hole of trying to figure out where that came from.
