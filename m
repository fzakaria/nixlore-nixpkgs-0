From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix passthru override
Date: Mon, 08 Sep 2025 05:23:09 +0000
Message-ID: <440938.r3194989615@nixpkgs.nixlore.dev>
In-Reply-To: <440938@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938#pullrequestreview-3194989615
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nit: `//` is right associative and extremely low precedence... so these are redundant. At least for the multiline ones, removing them might make the nesting shallower and improve readability.

https://nix.dev/manual/nix/2.28/language/operators

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
