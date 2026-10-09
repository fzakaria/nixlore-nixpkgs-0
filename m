From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Fri, 09 Oct 2026 04:54:11 +0000
Message-ID: <547296.c6074532787@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-6074532787
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it was doing something weird with the PATH and not just adding in the `WINEPREFIX`. Patched that out and I think `winetricks` works. Just make sure the wine prefix you are using is there (first time setup) and all that.
