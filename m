From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.steam: xpadneo needs SDL_JOYSTICK_HIDAPI=0
Date: Tue, 23 Dec 2025 01:57:33 +0000
Message-ID: <473420.c3684768645@nixpkgs.nixlore.dev>
In-Reply-To: <473420@nixpkgs.nixlore.dev>
References: <473420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473420#issuecomment-3684768645
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is the upstream intended behaviour, there's little we can do. One good test would be to see what happens in other distros. If they behave the same, that's an upstream bug that's not on us to fix (barring issues like slow/dead/hostile upstreams).

We should not set this env var globally for everyone. What we could do though would be to have a convenience hardware option for that controller which would in turn set up everything required to use the controller, including this env var. If this is a general thing with xpadneo, it could live under that namespace.

I'd prefer if we knew the root cause of this issue before adding workarounds. Though such an option doesn't cost us much at all either so I wouldn't oppose its addition. Opinions might differ on that though.
