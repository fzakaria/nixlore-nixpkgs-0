From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Tue, 21 Apr 2026 09:52:10 +0000
Message-ID: <511832.c4287568511@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-4287568511
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the biggest blocker here (at least for x86_64-linux) is `python314Packages.extractcode`

I can't seem to get the tests to pass with 7zz even though the upstream updates to `scancode-plugins` suggest it can be used with 7zz.
I wonder if other distros skip some of these tests or our 7zz needs adjustment.
