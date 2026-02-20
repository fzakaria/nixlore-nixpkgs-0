From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bombsquad: no icon
Date: Fri, 20 Feb 2026 20:51:40 +0000
Message-ID: <488709.c3937103157@nixpkgs.nixlore.dev>
In-Reply-To: <488709@nixpkgs.nixlore.dev>
References: <488709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488709#issuecomment-3937103157
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Each icon theme has an index.theme file which enumerates all the directories libraries have to search icons in. For hicolor, index.theme is here: https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/master/index.theme. I see 512x512@2 in there but not 1024x1024.

This has inspired me to run a second treewide to go along with the main $out/share/pixmaps fixes, I'll be going through as many of these with huge icons, to give them 512x512 size ones.  So, hopefully this won't be near as much of an issue soon.
