From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hqplayer-desktop
Date: Wed, 24 Dec 2025 04:23:27 +0000
Message-ID: <472997.c3688629060@nixpkgs.nixlore.dev>
In-Reply-To: <472997@nixpkgs.nixlore.dev>
References: <472997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472997#issuecomment-3688629060
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For amd64: https://signalyst.com/bins/noble/hqplayer5desktop_5.16.2-43_amd64.deb
For arm64: https://signalyst.com/bins/trixie/hqplayer5desktop_5.16.2-43_arm64.deb

This will require a version bump.

I am not sure if this is worth doing in the long run. One concern is that the `/bins/noble` and `/bins/trixie` urls both return HTTP 403, so it is not possible to check whether older versions are archived. Since the current links are already broken, this may indicate an issue, and any updated links could break again quickly (version 5.13 appears to have been released in [May 2025](https://signalyst.com/hqplayer-5-desktop-5-13-0-released/)).
