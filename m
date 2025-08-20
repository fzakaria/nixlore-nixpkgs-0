From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxrender: propagate libx11
Date: Wed, 20 Aug 2025 18:33:16 +0000
Message-ID: <435337.c3207594270@nixpkgs.nixlore.dev>
In-Reply-To: <435337@nixpkgs.nixlore.dev>
References: <435337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435337#issuecomment-3207594270
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just checking: is the propagation definitely correct? It's not possible to use libxrender without needing libx11?

I did not do any really deep checking, but from what I can see, `xrender.pc` has a Requires on x11, and `Xrender.h` includes headers from libx11.
