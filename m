From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: move icon to spec-compliant location
Date: Fri, 17 Apr 2026 18:50:25 +0000
Message-ID: <495778.c4270518622@nixpkgs.nixlore.dev>
In-Reply-To: <495778@nixpkgs.nixlore.dev>
References: <495778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495778#issuecomment-4270518622
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

correct, $out/share/icons doesn't take size directories.

 The issue with $out/share/pixmaps is that the xdg icon theme spec only defines specifically /usr/share/pixmaps as a search path for pixmaps, and only some launchers support the incorrect path we were using before, since it's not official.
