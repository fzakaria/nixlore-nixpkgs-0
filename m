From: "gian-reto" <gian-reto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Sun, 12 Apr 2026 16:48:27 +0000
Message-ID: <498572.c4231954337@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4231954337
X-GitHub-Login: gian-reto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this on `aarch64-linux` (Lenovo X13s), both `0.10.7` and `0.10.8`. Works perfectly, and I would be excited if this was merged! Even `enableWideVine = true` correctly added Widevine support on `aarch64-linux`, which I was unsure if it would work because upstream Helium doesn't support Widevine out of the box yet, and enabling support for it on this architecture can be finicky.

The only issue I noticed was that the `.desktop` entry seems to be missing. While digging into this a bit, I noticed that there seems to be a `.desktop` file, but `Exec=` points at Chromium if I saw it correctly, which could result in it not being picked up by my launcher.
