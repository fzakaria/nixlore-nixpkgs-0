From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic: remove unnecessary dependency of cosmic-session.target on xdg-desktop-autostart.target
Date: Wed, 24 Jun 2026 04:45:47 +0000
Message-ID: <519447.c4785956979@nixpkgs.nixlore.dev>
In-Reply-To: <519447@nixpkgs.nixlore.dev>
References: <519447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519447#issuecomment-4785956979
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the recently refactored NixOS VM tests, the test is in a script that is executed upon login because of XDG autostart. As long as the test script _start_, we're good with XDG autostart. With the test not only starting but finishing successfully, this indicates that the delta I proposed is no longer necessary. :)
