From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: disable libcosmicAppHook includeSettings by default
Date: Wed, 29 Oct 2025 12:04:36 +0000
Message-ID: <456211.c3461168451@nixpkgs.nixlore.dev>
In-Reply-To: <456211@nixpkgs.nixlore.dev>
References: <456211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456211#issuecomment-3461168451
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Update

Thanks to @alyssais, @a-kenji, and others.
After a brief discussion with Michael Murphy in the Pop!_OS Mattermost and reading the comments here, I decided to adjust the scope and purpose of this PR to instead disable libcosmicAppHook's `includeSettings` by default.

I had concerns about this previously, as I had noticed some strange behavior with theming, but I could no longer reproduce this behavior after testing further. Everything seems to work as it should on my end, but I'd appreciate it if others could confirm.

Regarding the [purpose](https://github.com/NixOS/nixpkgs/blob/4a830cf221d1d5daaa94f06ce0348b3d9088658f/doc/languages-frameworks/cosmic.section.md#settings-fallback-ssec-cosmic-settings-fallback) of `includeSettings` in libcosmicAppHook - I now believe this is no longer a big concern when running the apps within COSMIC DE. Some COSMIC packages already provide their own default schemas.

In addition, maybe the path forward for NixOS should involve expanding on #440803 and providing some "sane" default configs, especially for `com.system76.CosmicTk`.
