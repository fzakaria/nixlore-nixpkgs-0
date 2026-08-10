From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-settings-daemon: cleanup dependencies
Date: Mon, 10 Aug 2026 08:02:10 +0000
Message-ID: <549502.c5237504306@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502#issuecomment-5237504306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source code, it is still used in a migration path:

https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/cfc3d88c6207e5716a56f336bb2523ccdf4b8113/plugins/keyboard/gsd-keyboard-manager.c#L202

Perhaps that should be dropped upstream.
