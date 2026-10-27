From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Tue, 27 Oct 2026 22:29:19 +0000
Message-ID: <579810.c6455177159@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6455177159
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note 2: I had to also downgrade Reaper and Pianoteq (and any other JACK-dependent software) to also use the older version - used this guide: https://nixos-and-flakes.thiscute.world/nixos-with-flakes/downgrade-or-upgrade-packages.

The real culprit might be in libjack2 instead. Not sure if things get built against libjack2 or pipewire.jack though if the latter is enabled. I would ping the maintainers... but there are none!
