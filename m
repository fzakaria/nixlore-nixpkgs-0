From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update action to create package bumps
Date: Sun, 30 Aug 2026 15:01:53 +0000
Message-ID: <535351.c5469439301@nixpkgs.nixlore.dev>
In-Reply-To: <535351@nixpkgs.nixlore.dev>
References: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351#issuecomment-5469439301
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow this is a really good point I never considered. [@r-ryantm](https://github.com/r-ryantm) only builds on x86 Linux machines, so Darwin only packages would never be updated because they can't be built.

Not only that, the amount of open `nixpkgs-update` issues and PRs that are simply ignored, even when they are easy to solve is large, giving the impression that it is not maintained:

- https://github.com/nix-community/nixpkgs-update/issues/559
- https://github.com/nix-community/nixpkgs-update/issues/546
- https://github.com/nix-community/nixpkgs-update/issues/513
- https://github.com/nix-community/nixpkgs-update/pull/556
- https://github.com/nix-community/nixpkgs-update/pull/553
