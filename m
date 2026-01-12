From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 12:53:42 +0000
Message-ID: <479132.c3738415324@nixpkgs.nixlore.dev>
In-Reply-To: <479132@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#issuecomment-3738415324
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks interesting! I recently packaged the deb version locally to try out the app, but your approach looks better!

I have a nitpick tho: there is a lot going on in a single commit. You are not only providing the init for the desktop version, but also changing the original opencode package, which goes beyond this PR. Could you refactor your changes in smaller commits, with proper commit messages and possibly an explanation on why the commit is relevant for this PR.
I think smaller changes, like the way the version flag is tested, can be also submitted in such a PR, especially if they are small tweaks which would take a long time to get merged in a separate PR.
