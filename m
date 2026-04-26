From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Sun, 26 Apr 2026 15:11:14 +0000
Message-ID: <513348.c4322329665@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4322329665
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For what it's worth I've been running groff 1.24.1 on macOS aarch64 for quite some time now and have not noticed any performance regression.

I don't expect this issue to be seen expect for big manpages like `man 5 configuration.nix`. One case that you may reproduce in macOS is `man 5 home-configuration.nix` since I also noted regressions there (from instantaneous to taking a few seconds to render).

Also when I run the `groff` commands manually there is a huge jump in warnings between the 2 versions, so this may also be part of the issue.
