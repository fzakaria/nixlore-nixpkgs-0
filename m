From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: macOS 27 Golden Gate permissions issues
Date: Thu, 10 Sep 2026 14:17:22 +0000
Message-ID: <559515.c5620149331@nixpkgs.nixlore.dev>
In-Reply-To: <559515@nixpkgs.nixlore.dev>
References: <559515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559515#issuecomment-5620149331
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the late update. I've had to poke around different types of the package, to see what LaunchServices actually says, and while doing that, effectively confirmed that the fix is already implemented. 

nixpkgs packages are not affected, however if you manage you installation through nixcord, however after a few odd hiccups, everything past this commit should be running as expected - https://github.com/4evy/nixcord/commit/f27f78ed9894c75868d5a09a43c998ec05da331d I imagine they've managed to catch this on their own, since 4evy is also the maintainer of that repository
