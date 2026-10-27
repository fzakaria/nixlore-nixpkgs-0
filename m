From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epic-games-launcher: init at 0.121.0
Date: Tue, 27 Oct 2026 17:35:05 +0000
Message-ID: <574139.c6449069489@nixpkgs.nixlore.dev>
In-Reply-To: <574139@nixpkgs.nixlore.dev>
References: <574139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574139#issuecomment-6449069489
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For libEOSSDK if it can be downloaded separately you should probably create a package for itself, so that then if needed it can be used by other packages.
> 
> Done, all libraries now come from nixpkgs, and only Epic's binary and libEOSSDK are taken from the AppImage. I was trying to do the same for libEOSSDK, but as far as I can tell it's only downloadable behind a login (Epic's developer portal), so for now I've kept the bundled one. I've update the PR body, and updated to the latest version

hey I got "Error: xrandr is not installed or not in PATH." when trying to launch a game so I think some dependencies are probably still missing
