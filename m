From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pelican-panel: enable plugin support
Date: Thu, 19 Nov 2026 11:15:30 +0000
Message-ID: <589604.c7007509940@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604#issuecomment-7007509940
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still kinda suspect that one of the artisan commands in pelican-setup have something to do with it despite restarting the service not doing anything.

Yes, that should be `artisan filament:optimize`; it caches Blade views (=precompiles the PHP) so changes to the backend won't be reflected by a refresh unless that's re-ran. Don't know why the restart of `phpfpm-pelican` works though
