From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Sat, 11 Apr 2026 02:42:05 +0000
Message-ID: <428824.c4227942703@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-4227942703
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, rebuilds are a normal part of changing stuff, large rebuilds are what staging is for.
it's also very clearly a patch, and deviates to solve a specific problem. Leaving them in $out/share/pixmaps is also problematic.

The spec defines the structure, of icon themes and their search paths, `xdg/default-icon-theme` is just the fallback default implementation. Patching it to add additional sizes has nothing to do with spec compliance (and we aren't removing existing features). The spec remains unchanged.
