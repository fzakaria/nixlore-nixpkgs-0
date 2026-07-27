From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maptool: white screen when opened
Date: Mon, 27 Jul 2026 00:12:24 +0000
Message-ID: <544857.c5086076140@nixpkgs.nixlore.dev>
In-Reply-To: <544857@nixpkgs.nixlore.dev>
References: <544857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544857#issuecomment-5086076140
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calling this resolved, then. Although maybe the maintainers of the niri module would like to set `_JAVA_AWT_WM_NONREPARENTING` in said module; I know [some](https://github.com/NixOS/nixpkgs/pull/15200) [other](https://github.com/NixOS/nixpkgs/pull/250761) [modules](https://github.com/NixOS/nixpkgs/pull/234680) have done this, though sway [leaves it up to the user](https://search.nixos.org/options?channel=26.05&query=programs.sway.extraSessionCommands&type=options#show=option%253Aprograms.sway.extraSessionCommands).
