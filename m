From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cage: fails to start mythtv
Date: Sat, 14 Nov 2026 09:20:56 +0000
Message-ID: <468366.c6875130699@nixpkgs.nixlore.dev>
In-Reply-To: <468366@nixpkgs.nixlore.dev>
References: <468366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468366#issuecomment-6875130699
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got 0.3 working with kodi. Haven't tried mythtv yet.

There was a bug in detecting full screen mode properly. I think that is already fixed in 0.3.1 which is in nixos-unstable. https://github.com/cage-kiosk/cage/commit/450dca3c641af5166094edea2de66c12a2f37b10

AI generated a patch that works against 0.3, I can supply on request. Probably better just to use 0.3.1 though.
