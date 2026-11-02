From: "Juliapixel" <Juliapixel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broadcast-box: 0-unstable-2025-06-04 -> 2.0.2-unstable-2026-06-25
Date: Mon, 02 Nov 2026 03:18:26 +0000
Message-ID: <540165.c6568211876@nixpkgs.nixlore.dev>
In-Reply-To: <540165@nixpkgs.nixlore.dev>
References: <540165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540165#issuecomment-6568211876
X-GitHub-Login: Juliapixel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> HTTPS_REDIRECT_PORT now defaults to 80 even when ENABLE_HTTP_REDIRECT is false

Turns out this option is named wrong and its behavior was changed upstream [here](https://github.com/Glimesh/broadcast-box/commit/75d115b3a7c917a818c5b476d381f13e8452f134), which made it work incorrectly even with the supplied sample .env files, so I both removed the default and made it work as expected with previous module configs.

The `notDefined` helper was just plain wrong and i fixed it now oopsie.
