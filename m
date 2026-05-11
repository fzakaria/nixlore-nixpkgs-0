From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] COSMIC: enable __structuredAttrs and strictDeps
Date: Mon, 11 May 2026 10:00:42 +0000
Message-ID: <518601.c4419510329@nixpkgs.nixlore.dev>
In-Reply-To: <518601@nixpkgs.nixlore.dev>
References: <518601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518601#issuecomment-4419510329
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my surprise, `rustPlatform.buildRustPackage` already defaults to enabling `strictDeps`. Added `strictDeps` for packages that don't have it implicitly/explicitly enabled. Removed "_unnecessary_" (for the lack of a better word) definition of `strictDeps` from `xdg-desktop-portal-cosmic` because `rustPlatform.buildRustPackage` already defines it.
