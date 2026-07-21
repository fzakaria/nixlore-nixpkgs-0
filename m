From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Tue, 21 Jul 2026 17:44:27 +0000
Message-ID: <528345.c5037200822@nixpkgs.nixlore.dev>
In-Reply-To: <528345@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#issuecomment-5037200822
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also @AnnoyingRain5, for me this crashes when i click Insert Cart ROM, can you repro? I fixed it by adding `wrapGAppsHook3` to `nativeBuildInputs`
