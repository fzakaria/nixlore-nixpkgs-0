From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wootility: desktop entry icon not found
Date: Sat, 07 Mar 2026 00:02:27 +0000
Message-ID: <497398.c4014869230@nixpkgs.nixlore.dev>
In-Reply-To: <497398@nixpkgs.nixlore.dev>
References: <497398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497398#issuecomment-4014869230
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im working on this, we need to either (a) patch hicolor to add 1024 or (b) rescale to 512. A few of these were merged before realizing this (but some also already were like this) I'll write the hicolor patch now so we can get feedback.

Sorry about this, it was bound to affect some people either way, cause some don't respect $out/share/pixmaps anyway.
