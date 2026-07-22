From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Wed, 22 Jul 2026 03:35:06 +0000
Message-ID: <528345.c5041546871@nixpkgs.nixlore.dev>
In-Reply-To: <528345@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#issuecomment-5041546871
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also @AnnoyingRain5, for me this crashes when i click Insert Cart ROM, can you repro? I fixed it by adding `wrapGAppsHook3` to `nativeBuildInputs`

Hm, I can repro, but it doesn't happen with `nix run` or by running binaries in `./result/bin`, only with the version in my system config (same derivation, but in my personal repo). Am I missing a best practice for testing packages?
