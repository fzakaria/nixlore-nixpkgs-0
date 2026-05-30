From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pactl: command not found
Date: Sat, 30 May 2026 09:19:14 +0000
Message-ID: <525793.c4582399083@nixpkgs.nixlore.dev>
In-Reply-To: <525793@nixpkgs.nixlore.dev>
References: <525793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525793#issuecomment-4582399083
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pipewire has a pulseaudio compatibility layer, so `pactl` can still do useful stuff on a system that runs pipewire.

I generally think we should add deps if there's any indication that a package needs it, but if someone wants to investigate if this one is really needed, that's fine too.
