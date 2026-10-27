From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Tue, 27 Oct 2026 23:33:29 +0000
Message-ID: <579810.c6456209704@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6456209704
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note 3: The actual system Pipewire version doesn't matter (tested against both 1.6.8 and 1.6.9). What matters is that the version that the JACK client is built against is downgraded to 1.6.8.

As a temporary fix for anyone else encountering this issue, all you need to downgrade is the version of any JACK clients you are using and nothing else.

For maintainers, please check what's going on with libjack2 or pipewire.jack.
