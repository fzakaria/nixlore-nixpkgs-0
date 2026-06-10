From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdotool: 3.20211022.1 -> 4.20260303.1 and adopt package
Date: Wed, 10 Jun 2026 03:55:38 +0000
Message-ID: <530193.c4666308618@nixpkgs.nixlore.dev>
In-Reply-To: <530193@nixpkgs.nixlore.dev>
References: <530193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530193#issuecomment-4666308618
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most build failures in `nixpkgs-review` were not due to this PR, 1 however was `spacedrive` still expects `libxdo.so.3` but this update bumped the `soname` to 4 tagging maintainers for awareness of this issue from a comment it seems like it's in the deb package itself
@DataHearth @heisfer @mikaelfangel @stepbrobd
