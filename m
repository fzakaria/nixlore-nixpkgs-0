From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: use electron_36
Date: Wed, 17 Sep 2025 17:41:25 +0000
Message-ID: <442657.c3303980103@nixpkgs.nixlore.dev>
In-Reply-To: <442657@nixpkgs.nixlore.dev>
References: <442657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442657#issuecomment-3303980103
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't be backported because all of the recent commits haven't been either. On the `release-25.05` branch, this package is still being built from the AppImage – version 3.3.12, which uses Electron 35.2.1. What is the best course of action here?

a) backport everything to `release-25.05` (possibly breaking changes, although no major breakage has been reported from `unstable` users)
b) mark the package on `release-25.05` as insecure (should be no big deal for end users as it's a from-binary packaging)
c) don't do anything?

I think b would be best, what do you think @pyrox0? I can take care of it then.
