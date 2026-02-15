From: "jazzpi" <jazzpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: remove dependency on services.displayManager
Date: Sun, 15 Feb 2026 09:19:43 +0000
Message-ID: <489812.c3903913132@nixpkgs.nixlore.dev>
In-Reply-To: <489812@nixpkgs.nixlore.dev>
References: <489812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489812#issuecomment-3903913132
X-GitHub-Login: jazzpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My UWSM sessions don't show up in SDDM at all anymore. I can see them under `/run/current-system/sw/share/wayland-sessions` though.

I've noticed `sudo strings /proc/$(pgrep -x sddm)/environ` doesn't show any reference to `/run/current-system/sw`, or an `XDG_DATA_DIRS` variable.
