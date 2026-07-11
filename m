From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: package from source
Date: Sat, 11 Jul 2026 20:22:41 +0000
Message-ID: <540070.c4948633550@nixpkgs.nixlore.dev>
In-Reply-To: <540070@nixpkgs.nixlore.dev>
References: <540070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540070#issuecomment-4948633550
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

Pushed an update adding a comment above the `sass-embedded` patch, linking to sass/embedded-host-node#334.

I replied inline on the two code suggestions. Short version: upstream is kind of idiosyncratic from both an npm and python point of view, so I had to do a little custom finagling instead of using the standard tools. Happy to adjust if I misjudged though.
