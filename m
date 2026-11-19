From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 11:23:34 +0000
Message-ID: <589604.c7007686491@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7007686491
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that should be `artisan filament:optimize`; it caches Blade views (=precompiles the PHP) so changes to the backend won't be reflected by a refresh unless that's re-ran.

Ah, that would do it.

> Don't know why the restart of phpfpm-pelican works though

I'm not sure either, maybe I did something weird while testing.
