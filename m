From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: crash on startup
Date: Wed, 03 Jun 2026 09:03:22 +0000
Message-ID: <526825.c4610717285@nixpkgs.nixlore.dev>
In-Reply-To: <526825@nixpkgs.nixlore.dev>
References: <526825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526825#issuecomment-4610717285
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you really think that the patch for MuseScore might be merged faster than the one on QT ?

Yes, the Qt Nixpkgs PR was merged but it will take ~3-4 weeks until the `staging` -> `staging-next` -> `master` -> `nixos-unstable` cycle will reach you.

> I don't know enough nix to understand exactly what you do in the MuseScore fix while the Qt patch seems trivial.

I wanted to perform a fix that will be faster then the Qt patch. As for the complicated Nix code in the Musescore PR, see https://discourse.nixos.org/t/rfc-nix-function-that-overrides-a-scope-with-automatic-inheritance-propagation/78025/7 .
