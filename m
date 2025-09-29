From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ceph with Python 3.12; move to pkgs/by-name
Date: Mon, 29 Sep 2025 13:04:36 +0000
Message-ID: <443671.c3346825384@nixpkgs.nixlore.dev>
In-Reply-To: <443671@nixpkgs.nixlore.dev>
References: <443671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443671#issuecomment-3346825384
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I'll get around to taking a closer look at this one soon, however it would be great if you could split the "move to pkgs/by-name" off into a separate commit.
With everything in the same commit the diff is *really* hard to review.
Separate commits would allow to review the code changes of either commit properly without having to cross-reference files, and it would allow proper comments using the GitHub review feature, which currently recognises all files as deleted and new, none as moved, as far as I can tell.

*Edit*: please note also the [nixpkgs commit conventions for pkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
