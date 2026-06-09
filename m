From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: force X11 backend by default
Date: Tue, 09 Jun 2026 14:21:09 +0000
Message-ID: <529068.c4660728378@nixpkgs.nixlore.dev>
In-Reply-To: <529068@nixpkgs.nixlore.dev>
References: <529068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529068#issuecomment-4660728378
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My expectation was that nixpkgs should prefer a working default package

Nixpkgs already does so.  `NIXOS_OZONE_WL` is not set by default on NixOS so this package does work by default.

Our [doc][] also mentions that enabling `NIXOS_OZONE_WL` can cause issues.

> If you are using Wayland you can choose to use the Ozone Wayland support in Chrome and several Electron apps by setting the environment variable `NIXOS_OZONE_WL=1` (for example via `environment.sessionVariables.NIXOS_OZONE_WL = "1"`). This is not enabled by default because Ozone Wayland is still under heavy development and behavior is not always flawless.

(I do not use Electron apps on my system so take my words with a grain of salt.)

[doc]: https://github.com/NixOS/nixpkgs/blob/9e87a3a3555970f6279bb6e8d862d662173ef6d5/nixos/doc/manual/release-notes/rl-2205.section.md?plain=1#L804-L809
