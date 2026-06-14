From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Sun, 14 Jun 2026 02:06:19 +0000
Message-ID: <519111.c4700414045@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4700414045
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also note that the limited Rosetta support is available as a test feature in macOS 27. It does not use Rosetta 2 (and actually disables it) and purportedly only works for games. It’s a test feature for now, but I expect this is how the compatibility will work in macOS 28 and later.

https://developer.apple.com/documentation/macos-release-notes/macos-27-release-notes#Gaming

> A new command line tool lets you enable support for legacy Intel-based games during beta releases. To enable it, run the following command in Terminal: `sudo game-test-tool enable`. Restart your Mac computer for the change to take effect. Once enabled, games run transparently through the new underlying system behavior. Note that enabling legacy game support disables Rosetta, non-game processes might crash or behave unexpectedly, and this feature is intended only for playing legacy Intel-based games and is not available outside of macOS beta releases.

I haven’t installed the beta, but if someone has, it might be worth seeing whether x86_64-darwin Wine runs at all. The direction CodeWeavers is going for CrossOver 27 makes me (and presumably they) think that it will not.
