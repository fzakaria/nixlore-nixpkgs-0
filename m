From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty
Date: Wed, 03 Dec 2025 04:28:00 +0000
Message-ID: <467368.c3605042426@nixpkgs.nixlore.dev>
In-Reply-To: <467368@nixpkgs.nixlore.dev>
References: <467368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467368#issuecomment-3605042426
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Known upstream issue (https://github.com/ghostty-org/ghostty/issues/9606). Right now we're just waiting for 1.2.4 to release and move to hosting these files ourselves (or perhaps pray for the iTerm2 color schemes repo to not nuke their release artifacts, but I think that is unlikely)

For now you can work around this by adding `-Demit-themes=false` to the build flags, or to override the `iterm2_themes` dependency to a version that still currently exists
