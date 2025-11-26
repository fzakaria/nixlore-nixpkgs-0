From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jellyfin-media-player
Date: Wed, 26 Nov 2025 19:37:13 +0000
Message-ID: <437865.c3582948626@nixpkgs.nixlore.dev>
In-Reply-To: <437865@nixpkgs.nixlore.dev>
References: <437865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437865#issuecomment-3582948626
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the derivation to build the current master which introduces (among other things) the QT6 support there: https://github.com/NixOS/nixpkgs/pull/465340

I've been testing that briefly. It does not seem to be completely broken. Feel free to test that with your setup, and hopefully find bugs coming from this build.

I'll polish and undraft the PR when upstream cuts out a new release.
