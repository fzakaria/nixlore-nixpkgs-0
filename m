From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] music-assistant: 2.6.0 -> 2.6.2, librespot-ma: 0.6.0-unstable-2025-08-10 -> 0.7.1-unstable-2025-11-06
Date: Wed, 12 Nov 2025 22:21:03 +0000
Message-ID: <458500.c3524151921@nixpkgs.nixlore.dev>
In-Reply-To: <458500@nixpkgs.nixlore.dev>
References: <458500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458500#issuecomment-3524151921
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tshakah Running `pkgs.music-assistant` from `unstable` with the stable (e.g. `25.05`) module is something we aren't supporting right now and likely never will.

You may be able to (temporarily) unblock your issue by aliasing `librespot-ma` from `unstable` to `librespot` in an overlay, but I have no time to validate this for you right now.

We will probably end up writing a wiki page similar to the one Home Asisstant has, specifically the <https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release> section.

Until then, feel free to open a dedicated issue for this instead of continuing with this thread here.
