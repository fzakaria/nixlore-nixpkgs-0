From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Fri, 10 Oct 2025 13:55:41 +0000
Message-ID: <445447.c3390290008@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3390290008
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is quite a difference between Nixpkgs as the base for our operating system NixOS and what users will do. We cannot provide all versions of all packages just because of required people and technical resources and we chose to be a distribution with up-to-date packages instead of old packages for which we would have to pick and build custom patches for security vulnerabilities.

The wonderful feature Nix provides is that you _can_ still have cmake3 and all others packages by either fetching them from older Nixpkgs revisions or by copying the derivation.

If for this package, this was the right decision, unclear. We aren't the first distro to switch, and others will do that too in the future.

I'm not a moderator, but I feel like this discussion here is not really helpful anymore, so I would like to ask you to stop this discussion, if you don't have new arguments and even then discourse is probably the better place. We understand this was not handled perfectly, and can in the future be more considerate about this (this already happens, e.g. with the glibc 2.42 bump)
